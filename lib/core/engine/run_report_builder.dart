import '../content/content_bundle.dart';
import '../content/content_ids.dart';
import '../content/event_card.dart';
import '../content/event_category.dart';
import 'auto_play.dart';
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
}) {
  final start = startRun(content: content, levelId: levelId, seed: seed);
  if (start is! RunStarted) {
    return null;
  }
  final replay = playUntilEnd(
    state: start.state,
    content: content,
    policy: recordedChoicePolicy(choiceIndices, fallback: firstChoicePolicy),
  );
  final logEntries = [...start.logEntries, ...replay.logEntries];
  final actualOutcome = outcomeOf(replay.finalState, content);
  final ending = replay.finalState.ending;
  return RunReport(
    outcome: actualOutcome,
    spendingRupiahByCategory: spendingRupiahByCategory(logEntries),
    totalInterestRupiah: _sumAmounts<InterestCharged>(logEntries, (entry) => entry.amountRupiah),
    totalLateFeeRupiah: _sumAmounts<LateFeeCharged>(logEntries, (entry) => entry.amountRupiah),
    gamblingLossRupiah: netLossRupiah(logEntries, EventCategory.gambling),
    investmentScamLossRupiah: netLossRupiah(logEntries, EventCategory.investmentScam),
    keyDecisions: _keyDecisions(replay, logEntries, actualOutcome, content),
    closingLine: ending == null ? null : content.endingOrNull(ending)?.closingLine,
  );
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

  for (final entry in logEntries) {
    switch (entry) {
      case ChoiceMade(:final spendingCategory, :final moneyDeltaRupiah):
        addSpending(spendingCategory, -moneyDeltaRupiah);
      case FixedExpensePaid(:final category, :final amountRupiah):
        addSpending(category, amountRupiah);
      case DebtRepaid(:final amountRupiah):
        addSpending(EventCategory.debt, amountRupiah);
      case _:
        break;
    }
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

List<KeyDecision> _keyDecisions(
  Playthrough replay,
  List<RunLogEntry> logEntries,
  RunOutcome actualOutcome,
  ContentBundle content,
) {
  final choiceEntries = logEntries.whereType<ChoiceMade>().toList();
  final continuationPolicy = _originalChoiceOrFirstPolicy(choiceEntries);
  final candidates = <KeyDecision>[];
  for (final (index, stateBeforeChoice) in replay.statesBeforeChoices.indexed) {
    if (index >= choiceEntries.length) {
      break;
    }
    final decision = _strongestAlternativeOrNull(
      stateBeforeChoice: stateBeforeChoice,
      choiceEntry: choiceEntries[index],
      actualOutcome: actualOutcome,
      content: content,
      continuationPolicy: continuationPolicy,
    );
    if (decision != null && decision.impactScore > 0) {
      candidates.add(decision);
    }
  }
  candidates.sort((first, second) {
    final byImpact = second.impactScore.compareTo(first.impactScore);
    return byImpact != 0 ? byImpact : first.dayNumber.compareTo(second.dayNumber);
  });
  return candidates.take(keyDecisionCount).toList();
}

KeyDecision? _strongestAlternativeOrNull({
  required GameState stateBeforeChoice,
  required ChoiceMade choiceEntry,
  required RunOutcome actualOutcome,
  required ContentBundle content,
  required ChoicePolicy continuationPolicy,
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
  );
  return outcomeOf(continuation.finalState, content);
}

int _impactScore(RunOutcome actual, RunOutcome alternative) {
  final starDifference = (actual.stars - alternative.stars).abs();
  final netWorthDifference = (actual.netWorthRupiah - alternative.netWorthRupiah).abs();
  return starDifference * starImpactRupiah + netWorthDifference;
}

ChoicePolicy _originalChoiceOrFirstPolicy(List<ChoiceMade> originalChoices) {
  final choiceIndexByDayAndEvent = {
    for (final entry in originalChoices)
      _dayEventKey(entry.dayNumber, entry.eventId): entry.choiceIndex,
  };
  return (GameState state, EventCard card) =>
      choiceIndexByDayAndEvent[_dayEventKey(state.dayNumber, card.id)] ?? 0;
}

String _dayEventKey(int dayNumber, EventId eventId) => '$dayNumber:${eventId.value}';
