import '../content/content_bundle.dart';
import '../content/content_ids.dart';
import '../content/event_card.dart';
import '../content/event_category.dart';
import 'auto_play.dart';
import 'free_action_policy.dart';
import 'game_engine.dart';
import 'game_state.dart';
import 'key_decision.dart';
import 'player_action.dart';
import 'run_log_entry.dart';
import 'run_outcome.dart';
import 'run_report.dart';
import 'run_start.dart';
import 'step_result.dart';

const keyDecisionCount = 3;
const starImpactRupiah = 1000000;

List<int> choiceIndicesFrom(List<RunLogEntry> logEntries) {
  return [
    for (final entry in logEntries)
      if (entry is ChoiceMade) entry.choiceIndex,
  ];
}

RunReport? reportForRun({
  required ContentBundle content,
  required LevelId levelId,
  required int seed,
  required List<int> choiceIndices,
  List<RecordedFreeAction> freeActions = const [],
}) {
  final calculation = RunReportCalculation.startOrNull(
    content: content,
    levelId: levelId,
    seed: seed,
    choiceIndices: choiceIndices,
    freeActions: freeActions,
  );
  if (calculation == null) {
    return null;
  }
  while (!calculation.isFinished) {
    calculation.evaluateNextChoice();
  }
  return calculation.report();
}

class RunReportCalculation {
  RunReportCalculation._({
    required this._content,
    required this._replay,
    required this._logEntries,
    required this._choiceEntries,
    required this._freeActions,
  }) : _actualOutcome = outcomeOf(_replay.finalState, _content),
       _continuationPolicy = alternativeReplayPolicy(_choiceEntries);

  static RunReportCalculation? startOrNull({
    required ContentBundle content,
    required LevelId levelId,
    required int seed,
    required List<int> choiceIndices,
    List<RecordedFreeAction> freeActions = const [],
  }) {
    final start = startRun(content: content, levelId: levelId, seed: seed);
    if (start is! RunStarted) {
      return null;
    }
    final replay = playUntilEnd(
      state: start.state,
      content: content,
      policy: recordedChoicePolicy(choiceIndices, fallback: firstChoicePolicy),
      freeActionPolicy: recordedFreeActionPolicy(freeActions),
    );
    final logEntries = [...start.logEntries, ...replay.logEntries];
    return RunReportCalculation._(
      content: content,
      replay: replay,
      logEntries: logEntries,
      choiceEntries: logEntries.whereType<ChoiceMade>().toList(),
      freeActions: freeActions,
    );
  }

  final ContentBundle _content;
  final Playthrough _replay;
  final List<RunLogEntry> _logEntries;
  final List<ChoiceMade> _choiceEntries;
  final List<RecordedFreeAction> _freeActions;
  final RunOutcome _actualOutcome;
  final ChoicePolicy _continuationPolicy;
  final List<KeyDecision> _candidates = [];
  int _nextChoicePosition = 0;

  bool get isFinished =>
      _nextChoicePosition >= _choiceEntries.length ||
      _nextChoicePosition >= _replay.statesBeforeChoices.length;

  void evaluateNextChoice() {
    if (isFinished) {
      return;
    }
    final decision = _strongestAlternativeOrNull(
      stateBeforeChoice: _replay.statesBeforeChoices[_nextChoicePosition],
      choiceEntry: _choiceEntries[_nextChoicePosition],
      actualOutcome: _actualOutcome,
      content: _content,
      continuationPolicy: _continuationPolicy,
      freeActions: _freeActions,
    );
    _nextChoicePosition++;
    if (decision != null && decision.impactScore > 0) {
      _candidates.add(decision);
    }
  }

  RunReport report() {
    final ending = _replay.finalState.ending;
    return RunReport(
      outcome: _actualOutcome,
      spendingRupiahByCategory: spendingRupiahByCategory(_logEntries),
      totalInterestRupiah: _sumAmounts<InterestCharged>(_logEntries, (entry) => entry.amountRupiah),
      totalLateFeeRupiah: _sumAmounts<LateFeeCharged>(_logEntries, (entry) => entry.amountRupiah),
      gamblingLossRupiah: netLossRupiah(_logEntries, EventCategory.gambling),
      investmentScamLossRupiah: netLossRupiah(_logEntries, EventCategory.investmentScam),
      keyDecisions: _strongestDecisions(_candidates),
      closingLine: ending == null ? null : _content.endingOrNull(ending)?.closingLine,
    );
  }
}

RunOutcome outcomeOf(GameState state, ContentBundle content) {
  final ending = state.ending;
  return RunOutcome(
    ending: ending,
    stars: ending == null ? 0 : content.endingOrNull(ending)?.stars ?? 0,
    finalMoneyRupiah: state.stats.moneyRupiah,
    outstandingDebtRupiah: state.debtLedger.totalOutstandingRupiah,
  );
}

Map<EventCategory, int> spendingRupiahByCategory(List<RunLogEntry> logEntries) {
  final spending = <EventCategory, int>{};
  void addSpending(EventCategory category, int amountRupiah) {
    if (amountRupiah > 0) {
      spending[category] = (spending[category] ?? 0) + amountRupiah;
    }
  }

  for (final entry in logEntries.whereType<ChoiceMade>()) {
    addSpending(entry.spendingCategory, -entry.moneyDeltaRupiah);
  }
  for (final entry in logEntries.whereType<FixedExpensePaid>()) {
    addSpending(entry.category, entry.amountRupiah);
  }
  for (final entry in logEntries.whereType<RoutineFollowed>()) {
    addSpending(entry.category, -entry.moneyDeltaRupiah);
  }
  for (final entry in logEntries.whereType<DailyActionTaken>()) {
    addSpending(entry.category, -entry.moneyDeltaRupiah);
  }
  for (final entry in logEntries.whereType<GoalReached>()) {
    addSpending(entry.category, entry.priceRupiah);
  }
  for (final entry in logEntries.whereType<DebtRepaid>()) {
    addSpending(EventCategory.debt, entry.amountRupiah);
  }
  return spending;
}

int netLossRupiah(List<RunLogEntry> logEntries, EventCategory category) {
  final netChangeRupiah = logEntries
      .whereType<ChoiceMade>()
      .where((entry) => entry.spendingCategory == category)
      .fold<int>(0, (total, entry) => total + entry.moneyDeltaRupiah);
  return netChangeRupiah < 0 ? -netChangeRupiah : 0;
}

int _sumAmounts<T extends RunLogEntry>(
  List<RunLogEntry> logEntries,
  int Function(T entry) amountOf,
) {
  return logEntries.whereType<T>().fold<int>(0, (total, entry) => total + amountOf(entry));
}

List<KeyDecision> _strongestDecisions(List<KeyDecision> candidates) {
  final sortedCandidates = List<KeyDecision>.of(candidates)
    ..sort((first, second) {
      final byImpact = second.impactScore.compareTo(first.impactScore);
      return byImpact != 0 ? byImpact : first.dayNumber.compareTo(second.dayNumber);
    });
  return sortedCandidates.take(keyDecisionCount).toList();
}

KeyDecision? _strongestAlternativeOrNull({
  required GameState stateBeforeChoice,
  required ChoiceMade choiceEntry,
  required RunOutcome actualOutcome,
  required ContentBundle content,
  required ChoicePolicy continuationPolicy,
  required List<RecordedFreeAction> freeActions,
}) {
  final card = content.eventCardOrNull(choiceEntry.eventId);
  if (card == null) {
    return null;
  }
  KeyDecision? strongest;
  for (var alternativeIndex = 0; alternativeIndex < card.choices.length; alternativeIndex++) {
    if (alternativeIndex == choiceEntry.choiceIndex) {
      continue;
    }
    final alternativeOutcome = _outcomeAfterAlternative(
      stateBeforeChoice,
      alternativeIndex,
      content,
      continuationPolicy,
      freeActions,
    );
    if (alternativeOutcome == null) {
      continue;
    }
    final decision = KeyDecision(
      dayNumber: choiceEntry.dayNumber,
      eventId: choiceEntry.eventId,
      chosenIndex: choiceEntry.choiceIndex,
      alternativeIndex: alternativeIndex,
      actualOutcome: actualOutcome,
      alternativeOutcome: alternativeOutcome,
      impactScore: _impactScore(actualOutcome, alternativeOutcome),
    );
    if (strongest == null || decision.impactScore > strongest.impactScore) {
      strongest = decision;
    }
  }
  return strongest;
}

RunOutcome? _outcomeAfterAlternative(
  GameState stateBeforeChoice,
  int alternativeIndex,
  ContentBundle content,
  ChoicePolicy continuationPolicy,
  List<RecordedFreeAction> freeActions,
) {
  final step = applyAction(
    stateBeforeChoice,
    PlayerAction.choiceSelected(choiceIndex: alternativeIndex),
    content,
  );
  if (step is! StepApplied) {
    return null;
  }
  final continuation = playUntilEnd(
    state: step.state,
    content: content,
    policy: continuationPolicy,
    freeActionPolicy: recordedFreeActionPolicy(freeActions),
  );
  return outcomeOf(continuation.finalState, content);
}

int _impactScore(RunOutcome actual, RunOutcome alternative) {
  final starDifference = (actual.stars - alternative.stars).abs();
  final netWorthDifference = (actual.netWorthRupiah - alternative.netWorthRupiah).abs();
  return starDifference * starImpactRupiah + netWorthDifference;
}

ChoicePolicy alternativeReplayPolicy(List<ChoiceMade> originalChoices) {
  final choiceIndexByDayAndEvent = {
    for (final entry in originalChoices)
      _dayEventKey(entry.dayNumber, entry.eventId): entry.choiceIndex,
  };
  final latestChoiceIndexByEvent = {
    for (final entry in originalChoices) entry.eventId: entry.choiceIndex,
  };
  return (GameState state, EventCard card) =>
      choiceIndexByDayAndEvent[_dayEventKey(state.dayNumber, card.id)] ??
      latestChoiceIndexByEvent[card.id] ??
      firstSafeChoicePolicy(state, card);
}

String _dayEventKey(int dayNumber, EventId eventId) => '$dayNumber:${eventId.value}';
