import 'package:freezed_annotation/freezed_annotation.dart';

import '../content/content_ids.dart';
import '../content/day_phase.dart';
import '../content/ending_type.dart';
import '../content/event_category.dart';
import '../content/temptation_type.dart';

part 'run_log_entry.freezed.dart';
part 'run_log_entry.g.dart';

@Freezed(unionKey: 'type')
sealed class RunLogEntry with _$RunLogEntry {
  const factory RunLogEntry.dayStarted({required int dayNumber}) = DayStarted;

  const factory RunLogEntry.salaryReceived({required int dayNumber, required int amountRupiah}) =
      SalaryReceived;

  const factory RunLogEntry.fixedExpensePaid({
    required int dayNumber,
    required String expenseId,
    required EventCategory category,
    required int amountRupiah,
  }) = FixedExpensePaid;

  const factory RunLogEntry.cardDrawn({
    required int dayNumber,
    required DayPhase phase,
    required EventId eventId,
  }) = CardDrawn;

  const factory RunLogEntry.choiceMade({
    required int dayNumber,
    required DayPhase phase,
    required EventId eventId,
    required int choiceIndex,
    required EventCategory spendingCategory,
    required int moneyDeltaRupiah,
    required int energyDelta,
    required int moodDelta,
    required int relationshipsDelta,
    required int gamblingAddictionDelta,
  }) = ChoiceMade;

  const factory RunLogEntry.routineFollowed({
    required int dayNumber,
    required String routineId,
    required String label,
    required EventCategory category,
    required int moneyDeltaRupiah,
    required int energyDelta,
    required int moodDelta,
    required int relationshipsDelta,
    @Default(false) bool isBroke,
    @Default(false) bool isCovered,
  }) = RoutineFollowed;

  const factory RunLogEntry.dailyActionTaken({
    required int dayNumber,
    required DayPhase phase,
    required DailyActionId actionId,
    required EventCategory category,
    required int moneyDeltaRupiah,
    required int energyDelta,
    required int moodDelta,
    required int relationshipsDelta,
  }) = DailyActionTaken;

  const factory RunLogEntry.goalDeposited({required int dayNumber, required int amountRupiah}) =
      GoalDeposited;

  const factory RunLogEntry.goalReached({
    required int dayNumber,
    required EventCategory category,
    required int priceRupiah,
    required int energyDelta,
    required int moodDelta,
    required int relationshipsDelta,
  }) = GoalReached;

  const factory RunLogEntry.goalSavingsWithdrawn({
    required int dayNumber,
    required DayPhase phase,
    required int amountRupiah,
  }) = GoalSavingsWithdrawn;

  const factory RunLogEntry.goalSavingsReturned({
    required int dayNumber,
    required int amountRupiah,
  }) = GoalSavingsReturned;

  const factory RunLogEntry.loanTaken({
    required int dayNumber,
    required int debtNumber,
    required LoanProductId loanProductId,
    required TemptationType temptationType,
    required int principalRupiah,
    required int receivedRupiah,
  }) = LoanTaken;

  const factory RunLogEntry.betSettled({
    required int dayNumber,
    required GamblingOfferId offerId,
    required int stakeRupiah,
    required int payoutRupiah,
  }) = BetSettled;

  const factory RunLogEntry.investmentCollapsed({
    required int dayNumber,
    required InvestmentSchemeId schemeId,
    required int lostRupiah,
  }) = InvestmentCollapsed;

  const factory RunLogEntry.interestCharged({
    required int dayNumber,
    required int debtNumber,
    required int amountRupiah,
  }) = InterestCharged;

  const factory RunLogEntry.lateFeeCharged({
    required int dayNumber,
    required int debtNumber,
    required int amountRupiah,
  }) = LateFeeCharged;

  const factory RunLogEntry.debtRepaid({
    required int dayNumber,
    required int debtNumber,
    required int amountRupiah,
    @Default(0) int remainingInstallments,
  }) = DebtRepaid;

  const factory RunLogEntry.debtPaymentMissed({
    required int dayNumber,
    required int debtNumber,
    required int amountDueRupiah,
  }) = DebtPaymentMissed;

  const factory RunLogEntry.creditScoreChanged({
    required int dayNumber,
    int? previousScore,
    required int newScore,
  }) = CreditScoreChanged;

  const factory RunLogEntry.forcedEventScheduled({
    required int dayNumber,
    required EventId eventId,
    required int dueDay,
  }) = ForcedEventScheduled;

  const factory RunLogEntry.runEnded({required int dayNumber, required EndingType endingType}) =
      RunEnded;

  factory RunLogEntry.fromJson(Map<String, Object?> json) => _$RunLogEntryFromJson(json);
}
