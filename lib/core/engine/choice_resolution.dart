import '../content/choice.dart';
import '../content/content_bundle.dart';
import '../content/event_card.dart';
import 'bet_settlement.dart';
import 'choice_affordability.dart';
import 'credit_score.dart';
import 'game_state.dart';
import 'investment.dart';
import 'investment_ledger.dart';
import 'routine_rules.dart';
import 'run_log_entry.dart';
import 'scheduled_follow_up.dart';
import 'stat_changes.dart';
import 'step_result.dart';

StepResult resolveChoice({
  required GameState state,
  required EventCard card,
  required int choiceIndex,
  required ContentBundle content,
}) {
  if (choiceIndex < 0 || choiceIndex >= card.choices.length) {
    return const StepRejected(StepRejection.choiceOutOfRange);
  }
  final choice = card.choices[choiceIndex];
  if (!canAffordChoice(choice: choice, moneyRupiah: state.stats.moneyRupiah, content: content)) {
    return const StepRejected(StepRejection.notEnoughMoney);
  }
  final bet = _settleBetIfPlaced(state, choice, content);
  final depositRupiah = _depositRupiahOf(choice, content);
  final effects = choice.effects.copyWith(
    moneyRupiah: choice.effects.moneyRupiah + bet.netRupiah - depositRupiah,
  );
  final statChange = applyStatEffects(state.stats, effects);
  final choiceEntry = RunLogEntry.choiceMade(
    dayNumber: state.dayNumber,
    phase: state.phase,
    eventId: card.id,
    choiceIndex: choiceIndex,
    spendingCategory: choice.spendingCategory ?? card.category,
    moneyDeltaRupiah: statChange.appliedEffects.moneyRupiah,
    energyDelta: statChange.appliedEffects.energy,
    moodDelta: statChange.appliedEffects.mood,
    relationshipsDelta: statChange.appliedEffects.relationships,
    gamblingAddictionDelta: statChange.appliedEffects.gamblingAddiction,
  );
  final choiceState = state.copyWith(
    stats: statChange.stats,
    flags: flagsAfterChange(
      currentFlags: state.flags,
      flagsToSet: choice.setFlags,
      flagsToClear: choice.clearFlags,
    ),
    scheduledFollowUps: _followUpsAfterChoice(state, choice),
    pendingEventIds: state.pendingEventIds.skip(1).toList(),
    investments: _investmentsAfterChoice(state, choice, content),
    betRngState: bet.betRngState,
    routines: routinesAfterChange(state.routines, choice.setRoutine),
  );
  final loanEntries = <RunLogEntry>[];
  final finalState = _takeLoanIfChosen(choiceState, choice, content, loanEntries);
  return StepApplied(
    state: finalState,
    logEntries: [choiceEntry, ...bet.logEntries, ...loanEntries],
  );
}

BetSettlement _settleBetIfPlaced(GameState state, Choice choice, ContentBundle content) {
  final offerId = choice.placeBet;
  final offer = offerId == null ? null : content.gamblingOfferOrNull(offerId);
  if (offer == null) {
    return BetSettlement(netRupiah: 0, betRngState: state.betRngState);
  }
  return settleBet(offer: offer, betRngState: state.betRngState, dayNumber: state.dayNumber);
}

int _depositRupiahOf(Choice choice, ContentBundle content) {
  final schemeId = choice.investIn;
  return schemeId == null ? 0 : content.investmentSchemeOrNull(schemeId)?.depositRupiah ?? 0;
}

List<Investment> _investmentsAfterChoice(GameState state, Choice choice, ContentBundle content) {
  final schemeId = choice.investIn;
  final scheme = schemeId == null ? null : content.investmentSchemeOrNull(schemeId);
  if (scheme == null) {
    return state.investments;
  }
  return investmentsAfterDeposit(
    investments: state.investments,
    scheme: scheme,
    dayNumber: state.dayNumber,
  );
}

List<ScheduledFollowUp> _followUpsAfterChoice(GameState state, Choice choice) {
  final followUp = choice.followUp;
  if (followUp == null) {
    return state.scheduledFollowUps;
  }
  return [
    ...state.scheduledFollowUps,
    ScheduledFollowUp(eventId: followUp.eventId, dueDay: state.dayNumber + followUp.afterDays),
  ];
}

GameState _takeLoanIfChosen(
  GameState state,
  Choice choice,
  ContentBundle content,
  List<RunLogEntry> logEntries,
) {
  final loanProductId = choice.takeLoan;
  final product = loanProductId == null ? null : content.loanProductOrNull(loanProductId);
  if (product == null) {
    return state;
  }
  final ledgerChange = state.debtLedger.takeLoan(
    product: product,
    dayNumber: state.dayNumber,
    ratePerMillionPerDay: product.interestRatePerMillionPerDay ?? 0,
    lateFeeRatePerMillionPerDay: product.lateFeeRatePerMillionPerDay ?? 0,
  );
  final fundedStats = state.stats.copyWith(
    moneyRupiah: state.stats.moneyRupiah + ledgerChange.moneyChangeRupiah,
  );
  final scoreChange = creditScoreAfterFirstLoan(
    stats: fundedStats,
    rules: content.creditScoreRules,
    dayNumber: state.dayNumber,
  );
  logEntries
    ..addAll(ledgerChange.logEntries)
    ..addAll(scoreChange.logEntries);
  return state.copyWith(debtLedger: ledgerChange.ledger, stats: scoreChange.stats);
}
