import '../../core/content/content_bundle.dart';
import '../../core/engine/run_log_entry.dart';
import '../../core/session/active_run.dart';
import 'advertised_temptation.dart';

const strongStatDrop = 15;

bool isStrongMoment(ActiveRun run, ContentBundle content) {
  final state = run.state;
  final hasBillDueToday = state.debtLedger.debts.any((debt) => debt.dueDay == state.dayNumber);
  return run.lastStepEntries.any(
    (entry) => switch (entry) {
      ChoiceMade() => _isStrongChoice(entry, content),
      DebtPaymentMissed() || InvestmentCollapsed() => true,
      RoutineFollowed(:final isBroke) => isBroke,
      DayStarted() => hasBillDueToday,
      SalaryReceived() ||
      FixedExpensePaid() ||
      CardDrawn() ||
      DailyActionTaken() ||
      GoalDeposited() ||
      GoalReached() ||
      GoalSavingsWithdrawn() ||
      GoalSavingsReturned() ||
      LoanTaken() ||
      BetSettled() ||
      InterestCharged() ||
      LateFeeCharged() ||
      DebtRepaid() ||
      CreditScoreChanged() ||
      ForcedEventScheduled() ||
      RunEnded() => false,
    },
  );
}

bool isScreenShaking(ActiveRun run, ContentBundle content) {
  final hasDayJustStarted = run.lastStepEntries.any((entry) => entry is DayStarted);
  return !hasDayJustStarted && isStrongMoment(run, content);
}

bool _isStrongChoice(ChoiceMade entry, ContentBundle content) {
  final card = content.eventCardOrNull(entry.eventId);
  if (card != null && isGamblingCard(card)) {
    return false;
  }
  return [
    entry.energyDelta,
    entry.moodDelta,
    entry.relationshipsDelta,
  ].any((delta) => delta <= -strongStatDrop);
}
