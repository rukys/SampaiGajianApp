// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'run_log_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
RunLogEntry _$RunLogEntryFromJson(
  Map<String, dynamic> json
) {
        switch (json['type']) {
                  case 'dayStarted':
          return DayStarted.fromJson(
            json
          );
                case 'salaryReceived':
          return SalaryReceived.fromJson(
            json
          );
                case 'fixedExpensePaid':
          return FixedExpensePaid.fromJson(
            json
          );
                case 'cardDrawn':
          return CardDrawn.fromJson(
            json
          );
                case 'choiceMade':
          return ChoiceMade.fromJson(
            json
          );
                case 'routineFollowed':
          return RoutineFollowed.fromJson(
            json
          );
                case 'dailyActionTaken':
          return DailyActionTaken.fromJson(
            json
          );
                case 'goalDeposited':
          return GoalDeposited.fromJson(
            json
          );
                case 'goalReached':
          return GoalReached.fromJson(
            json
          );
                case 'goalSavingsWithdrawn':
          return GoalSavingsWithdrawn.fromJson(
            json
          );
                case 'goalSavingsReturned':
          return GoalSavingsReturned.fromJson(
            json
          );
                case 'loanTaken':
          return LoanTaken.fromJson(
            json
          );
                case 'betSettled':
          return BetSettled.fromJson(
            json
          );
                case 'investmentCollapsed':
          return InvestmentCollapsed.fromJson(
            json
          );
                case 'interestCharged':
          return InterestCharged.fromJson(
            json
          );
                case 'lateFeeCharged':
          return LateFeeCharged.fromJson(
            json
          );
                case 'debtRepaid':
          return DebtRepaid.fromJson(
            json
          );
                case 'debtPaymentMissed':
          return DebtPaymentMissed.fromJson(
            json
          );
                case 'creditScoreChanged':
          return CreditScoreChanged.fromJson(
            json
          );
                case 'forcedEventScheduled':
          return ForcedEventScheduled.fromJson(
            json
          );
                case 'runEnded':
          return RunEnded.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'type',
  'RunLogEntry',
  'Invalid union type "${json['type']}"!'
);
        }
      
}

/// @nodoc
mixin _$RunLogEntry {

 int get dayNumber;
/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RunLogEntryCopyWith<RunLogEntry> get copyWith => _$RunLogEntryCopyWithImpl<RunLogEntry>(this as RunLogEntry, _$identity);

  /// Serializes this RunLogEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RunLogEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RunLogEntry&&(identical(other.dayNumber, _this.dayNumber) || other.dayNumber == _this.dayNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RunLogEntry;
  return Object.hash(runtimeType,_this.dayNumber);
}

@override
String toString() {
  final _this = this as RunLogEntry;
  return 'RunLogEntry(dayNumber: ${_this.dayNumber})';
}


}

/// @nodoc
abstract mixin class $RunLogEntryCopyWith<$Res>  {
  factory $RunLogEntryCopyWith(RunLogEntry value, $Res Function(RunLogEntry) _then) = _$RunLogEntryCopyWithImpl;
@useResult
$Res call({
 int dayNumber
});




}
/// @nodoc
class _$RunLogEntryCopyWithImpl<$Res>
    implements $RunLogEntryCopyWith<$Res> {
  _$RunLogEntryCopyWithImpl(this._self, this._then);

  final RunLogEntry _self;
  final $Res Function(RunLogEntry) _then;

/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dayNumber = null,}) {
  return _then(_self.copyWith(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RunLogEntry].
extension RunLogEntryPatterns on RunLogEntry {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DayStarted value)?  dayStarted,TResult Function( SalaryReceived value)?  salaryReceived,TResult Function( FixedExpensePaid value)?  fixedExpensePaid,TResult Function( CardDrawn value)?  cardDrawn,TResult Function( ChoiceMade value)?  choiceMade,TResult Function( RoutineFollowed value)?  routineFollowed,TResult Function( DailyActionTaken value)?  dailyActionTaken,TResult Function( GoalDeposited value)?  goalDeposited,TResult Function( GoalReached value)?  goalReached,TResult Function( GoalSavingsWithdrawn value)?  goalSavingsWithdrawn,TResult Function( GoalSavingsReturned value)?  goalSavingsReturned,TResult Function( LoanTaken value)?  loanTaken,TResult Function( BetSettled value)?  betSettled,TResult Function( InvestmentCollapsed value)?  investmentCollapsed,TResult Function( InterestCharged value)?  interestCharged,TResult Function( LateFeeCharged value)?  lateFeeCharged,TResult Function( DebtRepaid value)?  debtRepaid,TResult Function( DebtPaymentMissed value)?  debtPaymentMissed,TResult Function( CreditScoreChanged value)?  creditScoreChanged,TResult Function( ForcedEventScheduled value)?  forcedEventScheduled,TResult Function( RunEnded value)?  runEnded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DayStarted() when dayStarted != null:
return dayStarted(_that);case SalaryReceived() when salaryReceived != null:
return salaryReceived(_that);case FixedExpensePaid() when fixedExpensePaid != null:
return fixedExpensePaid(_that);case CardDrawn() when cardDrawn != null:
return cardDrawn(_that);case ChoiceMade() when choiceMade != null:
return choiceMade(_that);case RoutineFollowed() when routineFollowed != null:
return routineFollowed(_that);case DailyActionTaken() when dailyActionTaken != null:
return dailyActionTaken(_that);case GoalDeposited() when goalDeposited != null:
return goalDeposited(_that);case GoalReached() when goalReached != null:
return goalReached(_that);case GoalSavingsWithdrawn() when goalSavingsWithdrawn != null:
return goalSavingsWithdrawn(_that);case GoalSavingsReturned() when goalSavingsReturned != null:
return goalSavingsReturned(_that);case LoanTaken() when loanTaken != null:
return loanTaken(_that);case BetSettled() when betSettled != null:
return betSettled(_that);case InvestmentCollapsed() when investmentCollapsed != null:
return investmentCollapsed(_that);case InterestCharged() when interestCharged != null:
return interestCharged(_that);case LateFeeCharged() when lateFeeCharged != null:
return lateFeeCharged(_that);case DebtRepaid() when debtRepaid != null:
return debtRepaid(_that);case DebtPaymentMissed() when debtPaymentMissed != null:
return debtPaymentMissed(_that);case CreditScoreChanged() when creditScoreChanged != null:
return creditScoreChanged(_that);case ForcedEventScheduled() when forcedEventScheduled != null:
return forcedEventScheduled(_that);case RunEnded() when runEnded != null:
return runEnded(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DayStarted value)  dayStarted,required TResult Function( SalaryReceived value)  salaryReceived,required TResult Function( FixedExpensePaid value)  fixedExpensePaid,required TResult Function( CardDrawn value)  cardDrawn,required TResult Function( ChoiceMade value)  choiceMade,required TResult Function( RoutineFollowed value)  routineFollowed,required TResult Function( DailyActionTaken value)  dailyActionTaken,required TResult Function( GoalDeposited value)  goalDeposited,required TResult Function( GoalReached value)  goalReached,required TResult Function( GoalSavingsWithdrawn value)  goalSavingsWithdrawn,required TResult Function( GoalSavingsReturned value)  goalSavingsReturned,required TResult Function( LoanTaken value)  loanTaken,required TResult Function( BetSettled value)  betSettled,required TResult Function( InvestmentCollapsed value)  investmentCollapsed,required TResult Function( InterestCharged value)  interestCharged,required TResult Function( LateFeeCharged value)  lateFeeCharged,required TResult Function( DebtRepaid value)  debtRepaid,required TResult Function( DebtPaymentMissed value)  debtPaymentMissed,required TResult Function( CreditScoreChanged value)  creditScoreChanged,required TResult Function( ForcedEventScheduled value)  forcedEventScheduled,required TResult Function( RunEnded value)  runEnded,}){
final _that = this;
switch (_that) {
case DayStarted():
return dayStarted(_that);case SalaryReceived():
return salaryReceived(_that);case FixedExpensePaid():
return fixedExpensePaid(_that);case CardDrawn():
return cardDrawn(_that);case ChoiceMade():
return choiceMade(_that);case RoutineFollowed():
return routineFollowed(_that);case DailyActionTaken():
return dailyActionTaken(_that);case GoalDeposited():
return goalDeposited(_that);case GoalReached():
return goalReached(_that);case GoalSavingsWithdrawn():
return goalSavingsWithdrawn(_that);case GoalSavingsReturned():
return goalSavingsReturned(_that);case LoanTaken():
return loanTaken(_that);case BetSettled():
return betSettled(_that);case InvestmentCollapsed():
return investmentCollapsed(_that);case InterestCharged():
return interestCharged(_that);case LateFeeCharged():
return lateFeeCharged(_that);case DebtRepaid():
return debtRepaid(_that);case DebtPaymentMissed():
return debtPaymentMissed(_that);case CreditScoreChanged():
return creditScoreChanged(_that);case ForcedEventScheduled():
return forcedEventScheduled(_that);case RunEnded():
return runEnded(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DayStarted value)?  dayStarted,TResult? Function( SalaryReceived value)?  salaryReceived,TResult? Function( FixedExpensePaid value)?  fixedExpensePaid,TResult? Function( CardDrawn value)?  cardDrawn,TResult? Function( ChoiceMade value)?  choiceMade,TResult? Function( RoutineFollowed value)?  routineFollowed,TResult? Function( DailyActionTaken value)?  dailyActionTaken,TResult? Function( GoalDeposited value)?  goalDeposited,TResult? Function( GoalReached value)?  goalReached,TResult? Function( GoalSavingsWithdrawn value)?  goalSavingsWithdrawn,TResult? Function( GoalSavingsReturned value)?  goalSavingsReturned,TResult? Function( LoanTaken value)?  loanTaken,TResult? Function( BetSettled value)?  betSettled,TResult? Function( InvestmentCollapsed value)?  investmentCollapsed,TResult? Function( InterestCharged value)?  interestCharged,TResult? Function( LateFeeCharged value)?  lateFeeCharged,TResult? Function( DebtRepaid value)?  debtRepaid,TResult? Function( DebtPaymentMissed value)?  debtPaymentMissed,TResult? Function( CreditScoreChanged value)?  creditScoreChanged,TResult? Function( ForcedEventScheduled value)?  forcedEventScheduled,TResult? Function( RunEnded value)?  runEnded,}){
final _that = this;
switch (_that) {
case DayStarted() when dayStarted != null:
return dayStarted(_that);case SalaryReceived() when salaryReceived != null:
return salaryReceived(_that);case FixedExpensePaid() when fixedExpensePaid != null:
return fixedExpensePaid(_that);case CardDrawn() when cardDrawn != null:
return cardDrawn(_that);case ChoiceMade() when choiceMade != null:
return choiceMade(_that);case RoutineFollowed() when routineFollowed != null:
return routineFollowed(_that);case DailyActionTaken() when dailyActionTaken != null:
return dailyActionTaken(_that);case GoalDeposited() when goalDeposited != null:
return goalDeposited(_that);case GoalReached() when goalReached != null:
return goalReached(_that);case GoalSavingsWithdrawn() when goalSavingsWithdrawn != null:
return goalSavingsWithdrawn(_that);case GoalSavingsReturned() when goalSavingsReturned != null:
return goalSavingsReturned(_that);case LoanTaken() when loanTaken != null:
return loanTaken(_that);case BetSettled() when betSettled != null:
return betSettled(_that);case InvestmentCollapsed() when investmentCollapsed != null:
return investmentCollapsed(_that);case InterestCharged() when interestCharged != null:
return interestCharged(_that);case LateFeeCharged() when lateFeeCharged != null:
return lateFeeCharged(_that);case DebtRepaid() when debtRepaid != null:
return debtRepaid(_that);case DebtPaymentMissed() when debtPaymentMissed != null:
return debtPaymentMissed(_that);case CreditScoreChanged() when creditScoreChanged != null:
return creditScoreChanged(_that);case ForcedEventScheduled() when forcedEventScheduled != null:
return forcedEventScheduled(_that);case RunEnded() when runEnded != null:
return runEnded(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int dayNumber)?  dayStarted,TResult Function( int dayNumber,  int amountRupiah)?  salaryReceived,TResult Function( int dayNumber,  String expenseId,  EventCategory category,  int amountRupiah)?  fixedExpensePaid,TResult Function( int dayNumber,  DayPhase phase,  EventId eventId)?  cardDrawn,TResult Function( int dayNumber,  DayPhase phase,  EventId eventId,  int choiceIndex,  EventCategory spendingCategory,  int moneyDeltaRupiah,  int energyDelta,  int moodDelta,  int relationshipsDelta,  int gamblingAddictionDelta)?  choiceMade,TResult Function( int dayNumber,  String routineId,  String label,  EventCategory category,  int moneyDeltaRupiah,  int energyDelta,  int moodDelta,  int relationshipsDelta,  bool isBroke,  bool isCovered)?  routineFollowed,TResult Function( int dayNumber,  DayPhase phase,  DailyActionId actionId,  EventCategory category,  int moneyDeltaRupiah,  int energyDelta,  int moodDelta,  int relationshipsDelta)?  dailyActionTaken,TResult Function( int dayNumber,  int amountRupiah)?  goalDeposited,TResult Function( int dayNumber,  EventCategory category,  int priceRupiah,  int energyDelta,  int moodDelta,  int relationshipsDelta)?  goalReached,TResult Function( int dayNumber,  DayPhase phase,  int amountRupiah)?  goalSavingsWithdrawn,TResult Function( int dayNumber,  int amountRupiah)?  goalSavingsReturned,TResult Function( int dayNumber,  int debtNumber,  LoanProductId loanProductId,  TemptationType temptationType,  int principalRupiah,  int receivedRupiah)?  loanTaken,TResult Function( int dayNumber,  GamblingOfferId offerId,  int stakeRupiah,  int payoutRupiah)?  betSettled,TResult Function( int dayNumber,  InvestmentSchemeId schemeId,  int lostRupiah)?  investmentCollapsed,TResult Function( int dayNumber,  int debtNumber,  int amountRupiah)?  interestCharged,TResult Function( int dayNumber,  int debtNumber,  int amountRupiah)?  lateFeeCharged,TResult Function( int dayNumber,  int debtNumber,  int amountRupiah,  int remainingInstallments)?  debtRepaid,TResult Function( int dayNumber,  int debtNumber,  int amountDueRupiah)?  debtPaymentMissed,TResult Function( int dayNumber,  int? previousScore,  int newScore)?  creditScoreChanged,TResult Function( int dayNumber,  EventId eventId,  int dueDay)?  forcedEventScheduled,TResult Function( int dayNumber,  EndingType endingType)?  runEnded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DayStarted() when dayStarted != null:
return dayStarted(_that.dayNumber);case SalaryReceived() when salaryReceived != null:
return salaryReceived(_that.dayNumber,_that.amountRupiah);case FixedExpensePaid() when fixedExpensePaid != null:
return fixedExpensePaid(_that.dayNumber,_that.expenseId,_that.category,_that.amountRupiah);case CardDrawn() when cardDrawn != null:
return cardDrawn(_that.dayNumber,_that.phase,_that.eventId);case ChoiceMade() when choiceMade != null:
return choiceMade(_that.dayNumber,_that.phase,_that.eventId,_that.choiceIndex,_that.spendingCategory,_that.moneyDeltaRupiah,_that.energyDelta,_that.moodDelta,_that.relationshipsDelta,_that.gamblingAddictionDelta);case RoutineFollowed() when routineFollowed != null:
return routineFollowed(_that.dayNumber,_that.routineId,_that.label,_that.category,_that.moneyDeltaRupiah,_that.energyDelta,_that.moodDelta,_that.relationshipsDelta,_that.isBroke,_that.isCovered);case DailyActionTaken() when dailyActionTaken != null:
return dailyActionTaken(_that.dayNumber,_that.phase,_that.actionId,_that.category,_that.moneyDeltaRupiah,_that.energyDelta,_that.moodDelta,_that.relationshipsDelta);case GoalDeposited() when goalDeposited != null:
return goalDeposited(_that.dayNumber,_that.amountRupiah);case GoalReached() when goalReached != null:
return goalReached(_that.dayNumber,_that.category,_that.priceRupiah,_that.energyDelta,_that.moodDelta,_that.relationshipsDelta);case GoalSavingsWithdrawn() when goalSavingsWithdrawn != null:
return goalSavingsWithdrawn(_that.dayNumber,_that.phase,_that.amountRupiah);case GoalSavingsReturned() when goalSavingsReturned != null:
return goalSavingsReturned(_that.dayNumber,_that.amountRupiah);case LoanTaken() when loanTaken != null:
return loanTaken(_that.dayNumber,_that.debtNumber,_that.loanProductId,_that.temptationType,_that.principalRupiah,_that.receivedRupiah);case BetSettled() when betSettled != null:
return betSettled(_that.dayNumber,_that.offerId,_that.stakeRupiah,_that.payoutRupiah);case InvestmentCollapsed() when investmentCollapsed != null:
return investmentCollapsed(_that.dayNumber,_that.schemeId,_that.lostRupiah);case InterestCharged() when interestCharged != null:
return interestCharged(_that.dayNumber,_that.debtNumber,_that.amountRupiah);case LateFeeCharged() when lateFeeCharged != null:
return lateFeeCharged(_that.dayNumber,_that.debtNumber,_that.amountRupiah);case DebtRepaid() when debtRepaid != null:
return debtRepaid(_that.dayNumber,_that.debtNumber,_that.amountRupiah,_that.remainingInstallments);case DebtPaymentMissed() when debtPaymentMissed != null:
return debtPaymentMissed(_that.dayNumber,_that.debtNumber,_that.amountDueRupiah);case CreditScoreChanged() when creditScoreChanged != null:
return creditScoreChanged(_that.dayNumber,_that.previousScore,_that.newScore);case ForcedEventScheduled() when forcedEventScheduled != null:
return forcedEventScheduled(_that.dayNumber,_that.eventId,_that.dueDay);case RunEnded() when runEnded != null:
return runEnded(_that.dayNumber,_that.endingType);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int dayNumber)  dayStarted,required TResult Function( int dayNumber,  int amountRupiah)  salaryReceived,required TResult Function( int dayNumber,  String expenseId,  EventCategory category,  int amountRupiah)  fixedExpensePaid,required TResult Function( int dayNumber,  DayPhase phase,  EventId eventId)  cardDrawn,required TResult Function( int dayNumber,  DayPhase phase,  EventId eventId,  int choiceIndex,  EventCategory spendingCategory,  int moneyDeltaRupiah,  int energyDelta,  int moodDelta,  int relationshipsDelta,  int gamblingAddictionDelta)  choiceMade,required TResult Function( int dayNumber,  String routineId,  String label,  EventCategory category,  int moneyDeltaRupiah,  int energyDelta,  int moodDelta,  int relationshipsDelta,  bool isBroke,  bool isCovered)  routineFollowed,required TResult Function( int dayNumber,  DayPhase phase,  DailyActionId actionId,  EventCategory category,  int moneyDeltaRupiah,  int energyDelta,  int moodDelta,  int relationshipsDelta)  dailyActionTaken,required TResult Function( int dayNumber,  int amountRupiah)  goalDeposited,required TResult Function( int dayNumber,  EventCategory category,  int priceRupiah,  int energyDelta,  int moodDelta,  int relationshipsDelta)  goalReached,required TResult Function( int dayNumber,  DayPhase phase,  int amountRupiah)  goalSavingsWithdrawn,required TResult Function( int dayNumber,  int amountRupiah)  goalSavingsReturned,required TResult Function( int dayNumber,  int debtNumber,  LoanProductId loanProductId,  TemptationType temptationType,  int principalRupiah,  int receivedRupiah)  loanTaken,required TResult Function( int dayNumber,  GamblingOfferId offerId,  int stakeRupiah,  int payoutRupiah)  betSettled,required TResult Function( int dayNumber,  InvestmentSchemeId schemeId,  int lostRupiah)  investmentCollapsed,required TResult Function( int dayNumber,  int debtNumber,  int amountRupiah)  interestCharged,required TResult Function( int dayNumber,  int debtNumber,  int amountRupiah)  lateFeeCharged,required TResult Function( int dayNumber,  int debtNumber,  int amountRupiah,  int remainingInstallments)  debtRepaid,required TResult Function( int dayNumber,  int debtNumber,  int amountDueRupiah)  debtPaymentMissed,required TResult Function( int dayNumber,  int? previousScore,  int newScore)  creditScoreChanged,required TResult Function( int dayNumber,  EventId eventId,  int dueDay)  forcedEventScheduled,required TResult Function( int dayNumber,  EndingType endingType)  runEnded,}) {final _that = this;
switch (_that) {
case DayStarted():
return dayStarted(_that.dayNumber);case SalaryReceived():
return salaryReceived(_that.dayNumber,_that.amountRupiah);case FixedExpensePaid():
return fixedExpensePaid(_that.dayNumber,_that.expenseId,_that.category,_that.amountRupiah);case CardDrawn():
return cardDrawn(_that.dayNumber,_that.phase,_that.eventId);case ChoiceMade():
return choiceMade(_that.dayNumber,_that.phase,_that.eventId,_that.choiceIndex,_that.spendingCategory,_that.moneyDeltaRupiah,_that.energyDelta,_that.moodDelta,_that.relationshipsDelta,_that.gamblingAddictionDelta);case RoutineFollowed():
return routineFollowed(_that.dayNumber,_that.routineId,_that.label,_that.category,_that.moneyDeltaRupiah,_that.energyDelta,_that.moodDelta,_that.relationshipsDelta,_that.isBroke,_that.isCovered);case DailyActionTaken():
return dailyActionTaken(_that.dayNumber,_that.phase,_that.actionId,_that.category,_that.moneyDeltaRupiah,_that.energyDelta,_that.moodDelta,_that.relationshipsDelta);case GoalDeposited():
return goalDeposited(_that.dayNumber,_that.amountRupiah);case GoalReached():
return goalReached(_that.dayNumber,_that.category,_that.priceRupiah,_that.energyDelta,_that.moodDelta,_that.relationshipsDelta);case GoalSavingsWithdrawn():
return goalSavingsWithdrawn(_that.dayNumber,_that.phase,_that.amountRupiah);case GoalSavingsReturned():
return goalSavingsReturned(_that.dayNumber,_that.amountRupiah);case LoanTaken():
return loanTaken(_that.dayNumber,_that.debtNumber,_that.loanProductId,_that.temptationType,_that.principalRupiah,_that.receivedRupiah);case BetSettled():
return betSettled(_that.dayNumber,_that.offerId,_that.stakeRupiah,_that.payoutRupiah);case InvestmentCollapsed():
return investmentCollapsed(_that.dayNumber,_that.schemeId,_that.lostRupiah);case InterestCharged():
return interestCharged(_that.dayNumber,_that.debtNumber,_that.amountRupiah);case LateFeeCharged():
return lateFeeCharged(_that.dayNumber,_that.debtNumber,_that.amountRupiah);case DebtRepaid():
return debtRepaid(_that.dayNumber,_that.debtNumber,_that.amountRupiah,_that.remainingInstallments);case DebtPaymentMissed():
return debtPaymentMissed(_that.dayNumber,_that.debtNumber,_that.amountDueRupiah);case CreditScoreChanged():
return creditScoreChanged(_that.dayNumber,_that.previousScore,_that.newScore);case ForcedEventScheduled():
return forcedEventScheduled(_that.dayNumber,_that.eventId,_that.dueDay);case RunEnded():
return runEnded(_that.dayNumber,_that.endingType);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int dayNumber)?  dayStarted,TResult? Function( int dayNumber,  int amountRupiah)?  salaryReceived,TResult? Function( int dayNumber,  String expenseId,  EventCategory category,  int amountRupiah)?  fixedExpensePaid,TResult? Function( int dayNumber,  DayPhase phase,  EventId eventId)?  cardDrawn,TResult? Function( int dayNumber,  DayPhase phase,  EventId eventId,  int choiceIndex,  EventCategory spendingCategory,  int moneyDeltaRupiah,  int energyDelta,  int moodDelta,  int relationshipsDelta,  int gamblingAddictionDelta)?  choiceMade,TResult? Function( int dayNumber,  String routineId,  String label,  EventCategory category,  int moneyDeltaRupiah,  int energyDelta,  int moodDelta,  int relationshipsDelta,  bool isBroke,  bool isCovered)?  routineFollowed,TResult? Function( int dayNumber,  DayPhase phase,  DailyActionId actionId,  EventCategory category,  int moneyDeltaRupiah,  int energyDelta,  int moodDelta,  int relationshipsDelta)?  dailyActionTaken,TResult? Function( int dayNumber,  int amountRupiah)?  goalDeposited,TResult? Function( int dayNumber,  EventCategory category,  int priceRupiah,  int energyDelta,  int moodDelta,  int relationshipsDelta)?  goalReached,TResult? Function( int dayNumber,  DayPhase phase,  int amountRupiah)?  goalSavingsWithdrawn,TResult? Function( int dayNumber,  int amountRupiah)?  goalSavingsReturned,TResult? Function( int dayNumber,  int debtNumber,  LoanProductId loanProductId,  TemptationType temptationType,  int principalRupiah,  int receivedRupiah)?  loanTaken,TResult? Function( int dayNumber,  GamblingOfferId offerId,  int stakeRupiah,  int payoutRupiah)?  betSettled,TResult? Function( int dayNumber,  InvestmentSchemeId schemeId,  int lostRupiah)?  investmentCollapsed,TResult? Function( int dayNumber,  int debtNumber,  int amountRupiah)?  interestCharged,TResult? Function( int dayNumber,  int debtNumber,  int amountRupiah)?  lateFeeCharged,TResult? Function( int dayNumber,  int debtNumber,  int amountRupiah,  int remainingInstallments)?  debtRepaid,TResult? Function( int dayNumber,  int debtNumber,  int amountDueRupiah)?  debtPaymentMissed,TResult? Function( int dayNumber,  int? previousScore,  int newScore)?  creditScoreChanged,TResult? Function( int dayNumber,  EventId eventId,  int dueDay)?  forcedEventScheduled,TResult? Function( int dayNumber,  EndingType endingType)?  runEnded,}) {final _that = this;
switch (_that) {
case DayStarted() when dayStarted != null:
return dayStarted(_that.dayNumber);case SalaryReceived() when salaryReceived != null:
return salaryReceived(_that.dayNumber,_that.amountRupiah);case FixedExpensePaid() when fixedExpensePaid != null:
return fixedExpensePaid(_that.dayNumber,_that.expenseId,_that.category,_that.amountRupiah);case CardDrawn() when cardDrawn != null:
return cardDrawn(_that.dayNumber,_that.phase,_that.eventId);case ChoiceMade() when choiceMade != null:
return choiceMade(_that.dayNumber,_that.phase,_that.eventId,_that.choiceIndex,_that.spendingCategory,_that.moneyDeltaRupiah,_that.energyDelta,_that.moodDelta,_that.relationshipsDelta,_that.gamblingAddictionDelta);case RoutineFollowed() when routineFollowed != null:
return routineFollowed(_that.dayNumber,_that.routineId,_that.label,_that.category,_that.moneyDeltaRupiah,_that.energyDelta,_that.moodDelta,_that.relationshipsDelta,_that.isBroke,_that.isCovered);case DailyActionTaken() when dailyActionTaken != null:
return dailyActionTaken(_that.dayNumber,_that.phase,_that.actionId,_that.category,_that.moneyDeltaRupiah,_that.energyDelta,_that.moodDelta,_that.relationshipsDelta);case GoalDeposited() when goalDeposited != null:
return goalDeposited(_that.dayNumber,_that.amountRupiah);case GoalReached() when goalReached != null:
return goalReached(_that.dayNumber,_that.category,_that.priceRupiah,_that.energyDelta,_that.moodDelta,_that.relationshipsDelta);case GoalSavingsWithdrawn() when goalSavingsWithdrawn != null:
return goalSavingsWithdrawn(_that.dayNumber,_that.phase,_that.amountRupiah);case GoalSavingsReturned() when goalSavingsReturned != null:
return goalSavingsReturned(_that.dayNumber,_that.amountRupiah);case LoanTaken() when loanTaken != null:
return loanTaken(_that.dayNumber,_that.debtNumber,_that.loanProductId,_that.temptationType,_that.principalRupiah,_that.receivedRupiah);case BetSettled() when betSettled != null:
return betSettled(_that.dayNumber,_that.offerId,_that.stakeRupiah,_that.payoutRupiah);case InvestmentCollapsed() when investmentCollapsed != null:
return investmentCollapsed(_that.dayNumber,_that.schemeId,_that.lostRupiah);case InterestCharged() when interestCharged != null:
return interestCharged(_that.dayNumber,_that.debtNumber,_that.amountRupiah);case LateFeeCharged() when lateFeeCharged != null:
return lateFeeCharged(_that.dayNumber,_that.debtNumber,_that.amountRupiah);case DebtRepaid() when debtRepaid != null:
return debtRepaid(_that.dayNumber,_that.debtNumber,_that.amountRupiah,_that.remainingInstallments);case DebtPaymentMissed() when debtPaymentMissed != null:
return debtPaymentMissed(_that.dayNumber,_that.debtNumber,_that.amountDueRupiah);case CreditScoreChanged() when creditScoreChanged != null:
return creditScoreChanged(_that.dayNumber,_that.previousScore,_that.newScore);case ForcedEventScheduled() when forcedEventScheduled != null:
return forcedEventScheduled(_that.dayNumber,_that.eventId,_that.dueDay);case RunEnded() when runEnded != null:
return runEnded(_that.dayNumber,_that.endingType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class DayStarted implements RunLogEntry {
  const DayStarted({required this.dayNumber,  String? $type}): $type = $type ?? 'dayStarted';
  factory DayStarted.fromJson(Map<String, dynamic> json) => _$DayStartedFromJson(json);

@override final  int dayNumber;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DayStartedCopyWith<DayStarted> get copyWith => _$DayStartedCopyWithImpl<DayStarted>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DayStartedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DayStarted&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dayNumber);
}

@override
String toString() {
    return 'RunLogEntry.dayStarted(dayNumber: $dayNumber)';
}


}

/// @nodoc
abstract mixin class $DayStartedCopyWith<$Res> implements $RunLogEntryCopyWith<$Res> {
  factory $DayStartedCopyWith(DayStarted value, $Res Function(DayStarted) _then) = _$DayStartedCopyWithImpl;
@override @useResult
$Res call({
 int dayNumber
});




}
/// @nodoc
class _$DayStartedCopyWithImpl<$Res>
    implements $DayStartedCopyWith<$Res> {
  _$DayStartedCopyWithImpl(this._self, this._then);

  final DayStarted _self;
  final $Res Function(DayStarted) _then;

/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = null,}) {
  return _then(DayStarted(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class SalaryReceived implements RunLogEntry {
  const SalaryReceived({required this.dayNumber, required this.amountRupiah,  String? $type}): $type = $type ?? 'salaryReceived';
  factory SalaryReceived.fromJson(Map<String, dynamic> json) => _$SalaryReceivedFromJson(json);

@override final  int dayNumber;
 final  int amountRupiah;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SalaryReceivedCopyWith<SalaryReceived> get copyWith => _$SalaryReceivedCopyWithImpl<SalaryReceived>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SalaryReceivedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SalaryReceived&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.amountRupiah, amountRupiah) || other.amountRupiah == amountRupiah));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dayNumber,amountRupiah);
}

@override
String toString() {
    return 'RunLogEntry.salaryReceived(dayNumber: $dayNumber, amountRupiah: $amountRupiah)';
}


}

/// @nodoc
abstract mixin class $SalaryReceivedCopyWith<$Res> implements $RunLogEntryCopyWith<$Res> {
  factory $SalaryReceivedCopyWith(SalaryReceived value, $Res Function(SalaryReceived) _then) = _$SalaryReceivedCopyWithImpl;
@override @useResult
$Res call({
 int dayNumber, int amountRupiah
});




}
/// @nodoc
class _$SalaryReceivedCopyWithImpl<$Res>
    implements $SalaryReceivedCopyWith<$Res> {
  _$SalaryReceivedCopyWithImpl(this._self, this._then);

  final SalaryReceived _self;
  final $Res Function(SalaryReceived) _then;

/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = null,Object? amountRupiah = null,}) {
  return _then(SalaryReceived(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,amountRupiah: null == amountRupiah ? _self.amountRupiah : amountRupiah // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class FixedExpensePaid implements RunLogEntry {
  const FixedExpensePaid({required this.dayNumber, required this.expenseId, required this.category, required this.amountRupiah,  String? $type}): $type = $type ?? 'fixedExpensePaid';
  factory FixedExpensePaid.fromJson(Map<String, dynamic> json) => _$FixedExpensePaidFromJson(json);

@override final  int dayNumber;
 final  String expenseId;
 final  EventCategory category;
 final  int amountRupiah;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FixedExpensePaidCopyWith<FixedExpensePaid> get copyWith => _$FixedExpensePaidCopyWithImpl<FixedExpensePaid>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FixedExpensePaidToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FixedExpensePaid&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.expenseId, expenseId) || other.expenseId == expenseId)&&(identical(other.category, category) || other.category == category)&&(identical(other.amountRupiah, amountRupiah) || other.amountRupiah == amountRupiah));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dayNumber,expenseId,category,amountRupiah);
}

@override
String toString() {
    return 'RunLogEntry.fixedExpensePaid(dayNumber: $dayNumber, expenseId: $expenseId, category: $category, amountRupiah: $amountRupiah)';
}


}

/// @nodoc
abstract mixin class $FixedExpensePaidCopyWith<$Res> implements $RunLogEntryCopyWith<$Res> {
  factory $FixedExpensePaidCopyWith(FixedExpensePaid value, $Res Function(FixedExpensePaid) _then) = _$FixedExpensePaidCopyWithImpl;
@override @useResult
$Res call({
 int dayNumber, String expenseId, EventCategory category, int amountRupiah
});




}
/// @nodoc
class _$FixedExpensePaidCopyWithImpl<$Res>
    implements $FixedExpensePaidCopyWith<$Res> {
  _$FixedExpensePaidCopyWithImpl(this._self, this._then);

  final FixedExpensePaid _self;
  final $Res Function(FixedExpensePaid) _then;

/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = null,Object? expenseId = null,Object? category = null,Object? amountRupiah = null,}) {
  return _then(FixedExpensePaid(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,expenseId: null == expenseId ? _self.expenseId : expenseId // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as EventCategory,amountRupiah: null == amountRupiah ? _self.amountRupiah : amountRupiah // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class CardDrawn implements RunLogEntry {
  const CardDrawn({required this.dayNumber, required this.phase, required this.eventId,  String? $type}): $type = $type ?? 'cardDrawn';
  factory CardDrawn.fromJson(Map<String, dynamic> json) => _$CardDrawnFromJson(json);

@override final  int dayNumber;
 final  DayPhase phase;
 final  EventId eventId;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CardDrawnCopyWith<CardDrawn> get copyWith => _$CardDrawnCopyWithImpl<CardDrawn>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CardDrawnToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CardDrawn&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.eventId, eventId) || other.eventId == eventId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dayNumber,phase,eventId);
}

@override
String toString() {
    return 'RunLogEntry.cardDrawn(dayNumber: $dayNumber, phase: $phase, eventId: $eventId)';
}


}

/// @nodoc
abstract mixin class $CardDrawnCopyWith<$Res> implements $RunLogEntryCopyWith<$Res> {
  factory $CardDrawnCopyWith(CardDrawn value, $Res Function(CardDrawn) _then) = _$CardDrawnCopyWithImpl;
@override @useResult
$Res call({
 int dayNumber, DayPhase phase, EventId eventId
});




}
/// @nodoc
class _$CardDrawnCopyWithImpl<$Res>
    implements $CardDrawnCopyWith<$Res> {
  _$CardDrawnCopyWithImpl(this._self, this._then);

  final CardDrawn _self;
  final $Res Function(CardDrawn) _then;

/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = null,Object? phase = null,Object? eventId = null,}) {
  return _then(CardDrawn(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as DayPhase,eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as EventId,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ChoiceMade implements RunLogEntry {
  const ChoiceMade({required this.dayNumber, required this.phase, required this.eventId, required this.choiceIndex, required this.spendingCategory, required this.moneyDeltaRupiah, required this.energyDelta, required this.moodDelta, required this.relationshipsDelta, required this.gamblingAddictionDelta,  String? $type}): $type = $type ?? 'choiceMade';
  factory ChoiceMade.fromJson(Map<String, dynamic> json) => _$ChoiceMadeFromJson(json);

@override final  int dayNumber;
 final  DayPhase phase;
 final  EventId eventId;
 final  int choiceIndex;
 final  EventCategory spendingCategory;
 final  int moneyDeltaRupiah;
 final  int energyDelta;
 final  int moodDelta;
 final  int relationshipsDelta;
 final  int gamblingAddictionDelta;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChoiceMadeCopyWith<ChoiceMade> get copyWith => _$ChoiceMadeCopyWithImpl<ChoiceMade>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChoiceMadeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChoiceMade&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.choiceIndex, choiceIndex) || other.choiceIndex == choiceIndex)&&(identical(other.spendingCategory, spendingCategory) || other.spendingCategory == spendingCategory)&&(identical(other.moneyDeltaRupiah, moneyDeltaRupiah) || other.moneyDeltaRupiah == moneyDeltaRupiah)&&(identical(other.energyDelta, energyDelta) || other.energyDelta == energyDelta)&&(identical(other.moodDelta, moodDelta) || other.moodDelta == moodDelta)&&(identical(other.relationshipsDelta, relationshipsDelta) || other.relationshipsDelta == relationshipsDelta)&&(identical(other.gamblingAddictionDelta, gamblingAddictionDelta) || other.gamblingAddictionDelta == gamblingAddictionDelta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dayNumber,phase,eventId,choiceIndex,spendingCategory,moneyDeltaRupiah,energyDelta,moodDelta,relationshipsDelta,gamblingAddictionDelta);
}

@override
String toString() {
    return 'RunLogEntry.choiceMade(dayNumber: $dayNumber, phase: $phase, eventId: $eventId, choiceIndex: $choiceIndex, spendingCategory: $spendingCategory, moneyDeltaRupiah: $moneyDeltaRupiah, energyDelta: $energyDelta, moodDelta: $moodDelta, relationshipsDelta: $relationshipsDelta, gamblingAddictionDelta: $gamblingAddictionDelta)';
}


}

/// @nodoc
abstract mixin class $ChoiceMadeCopyWith<$Res> implements $RunLogEntryCopyWith<$Res> {
  factory $ChoiceMadeCopyWith(ChoiceMade value, $Res Function(ChoiceMade) _then) = _$ChoiceMadeCopyWithImpl;
@override @useResult
$Res call({
 int dayNumber, DayPhase phase, EventId eventId, int choiceIndex, EventCategory spendingCategory, int moneyDeltaRupiah, int energyDelta, int moodDelta, int relationshipsDelta, int gamblingAddictionDelta
});




}
/// @nodoc
class _$ChoiceMadeCopyWithImpl<$Res>
    implements $ChoiceMadeCopyWith<$Res> {
  _$ChoiceMadeCopyWithImpl(this._self, this._then);

  final ChoiceMade _self;
  final $Res Function(ChoiceMade) _then;

/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = null,Object? phase = null,Object? eventId = null,Object? choiceIndex = null,Object? spendingCategory = null,Object? moneyDeltaRupiah = null,Object? energyDelta = null,Object? moodDelta = null,Object? relationshipsDelta = null,Object? gamblingAddictionDelta = null,}) {
  return _then(ChoiceMade(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as DayPhase,eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as EventId,choiceIndex: null == choiceIndex ? _self.choiceIndex : choiceIndex // ignore: cast_nullable_to_non_nullable
as int,spendingCategory: null == spendingCategory ? _self.spendingCategory : spendingCategory // ignore: cast_nullable_to_non_nullable
as EventCategory,moneyDeltaRupiah: null == moneyDeltaRupiah ? _self.moneyDeltaRupiah : moneyDeltaRupiah // ignore: cast_nullable_to_non_nullable
as int,energyDelta: null == energyDelta ? _self.energyDelta : energyDelta // ignore: cast_nullable_to_non_nullable
as int,moodDelta: null == moodDelta ? _self.moodDelta : moodDelta // ignore: cast_nullable_to_non_nullable
as int,relationshipsDelta: null == relationshipsDelta ? _self.relationshipsDelta : relationshipsDelta // ignore: cast_nullable_to_non_nullable
as int,gamblingAddictionDelta: null == gamblingAddictionDelta ? _self.gamblingAddictionDelta : gamblingAddictionDelta // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class RoutineFollowed implements RunLogEntry {
  const RoutineFollowed({required this.dayNumber, required this.routineId, required this.label, required this.category, required this.moneyDeltaRupiah, required this.energyDelta, required this.moodDelta, required this.relationshipsDelta, this.isBroke = false, this.isCovered = false,  String? $type}): $type = $type ?? 'routineFollowed';
  factory RoutineFollowed.fromJson(Map<String, dynamic> json) => _$RoutineFollowedFromJson(json);

@override final  int dayNumber;
 final  String routineId;
 final  String label;
 final  EventCategory category;
 final  int moneyDeltaRupiah;
 final  int energyDelta;
 final  int moodDelta;
 final  int relationshipsDelta;
@JsonKey() final  bool isBroke;
@JsonKey() final  bool isCovered;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RoutineFollowedCopyWith<RoutineFollowed> get copyWith => _$RoutineFollowedCopyWithImpl<RoutineFollowed>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RoutineFollowedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RoutineFollowed&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.routineId, routineId) || other.routineId == routineId)&&(identical(other.label, label) || other.label == label)&&(identical(other.category, category) || other.category == category)&&(identical(other.moneyDeltaRupiah, moneyDeltaRupiah) || other.moneyDeltaRupiah == moneyDeltaRupiah)&&(identical(other.energyDelta, energyDelta) || other.energyDelta == energyDelta)&&(identical(other.moodDelta, moodDelta) || other.moodDelta == moodDelta)&&(identical(other.relationshipsDelta, relationshipsDelta) || other.relationshipsDelta == relationshipsDelta)&&(identical(other.isBroke, isBroke) || other.isBroke == isBroke)&&(identical(other.isCovered, isCovered) || other.isCovered == isCovered));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dayNumber,routineId,label,category,moneyDeltaRupiah,energyDelta,moodDelta,relationshipsDelta,isBroke,isCovered);
}

@override
String toString() {
    return 'RunLogEntry.routineFollowed(dayNumber: $dayNumber, routineId: $routineId, label: $label, category: $category, moneyDeltaRupiah: $moneyDeltaRupiah, energyDelta: $energyDelta, moodDelta: $moodDelta, relationshipsDelta: $relationshipsDelta, isBroke: $isBroke, isCovered: $isCovered)';
}


}

/// @nodoc
abstract mixin class $RoutineFollowedCopyWith<$Res> implements $RunLogEntryCopyWith<$Res> {
  factory $RoutineFollowedCopyWith(RoutineFollowed value, $Res Function(RoutineFollowed) _then) = _$RoutineFollowedCopyWithImpl;
@override @useResult
$Res call({
 int dayNumber, String routineId, String label, EventCategory category, int moneyDeltaRupiah, int energyDelta, int moodDelta, int relationshipsDelta, bool isBroke, bool isCovered
});




}
/// @nodoc
class _$RoutineFollowedCopyWithImpl<$Res>
    implements $RoutineFollowedCopyWith<$Res> {
  _$RoutineFollowedCopyWithImpl(this._self, this._then);

  final RoutineFollowed _self;
  final $Res Function(RoutineFollowed) _then;

/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = null,Object? routineId = null,Object? label = null,Object? category = null,Object? moneyDeltaRupiah = null,Object? energyDelta = null,Object? moodDelta = null,Object? relationshipsDelta = null,Object? isBroke = null,Object? isCovered = null,}) {
  return _then(RoutineFollowed(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,routineId: null == routineId ? _self.routineId : routineId // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as EventCategory,moneyDeltaRupiah: null == moneyDeltaRupiah ? _self.moneyDeltaRupiah : moneyDeltaRupiah // ignore: cast_nullable_to_non_nullable
as int,energyDelta: null == energyDelta ? _self.energyDelta : energyDelta // ignore: cast_nullable_to_non_nullable
as int,moodDelta: null == moodDelta ? _self.moodDelta : moodDelta // ignore: cast_nullable_to_non_nullable
as int,relationshipsDelta: null == relationshipsDelta ? _self.relationshipsDelta : relationshipsDelta // ignore: cast_nullable_to_non_nullable
as int,isBroke: null == isBroke ? _self.isBroke : isBroke // ignore: cast_nullable_to_non_nullable
as bool,isCovered: null == isCovered ? _self.isCovered : isCovered // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
@JsonSerializable()

class DailyActionTaken implements RunLogEntry {
  const DailyActionTaken({required this.dayNumber, required this.phase, required this.actionId, required this.category, required this.moneyDeltaRupiah, required this.energyDelta, required this.moodDelta, required this.relationshipsDelta,  String? $type}): $type = $type ?? 'dailyActionTaken';
  factory DailyActionTaken.fromJson(Map<String, dynamic> json) => _$DailyActionTakenFromJson(json);

@override final  int dayNumber;
 final  DayPhase phase;
 final  DailyActionId actionId;
 final  EventCategory category;
 final  int moneyDeltaRupiah;
 final  int energyDelta;
 final  int moodDelta;
 final  int relationshipsDelta;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyActionTakenCopyWith<DailyActionTaken> get copyWith => _$DailyActionTakenCopyWithImpl<DailyActionTaken>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DailyActionTakenToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyActionTaken&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.actionId, actionId) || other.actionId == actionId)&&(identical(other.category, category) || other.category == category)&&(identical(other.moneyDeltaRupiah, moneyDeltaRupiah) || other.moneyDeltaRupiah == moneyDeltaRupiah)&&(identical(other.energyDelta, energyDelta) || other.energyDelta == energyDelta)&&(identical(other.moodDelta, moodDelta) || other.moodDelta == moodDelta)&&(identical(other.relationshipsDelta, relationshipsDelta) || other.relationshipsDelta == relationshipsDelta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dayNumber,phase,actionId,category,moneyDeltaRupiah,energyDelta,moodDelta,relationshipsDelta);
}

@override
String toString() {
    return 'RunLogEntry.dailyActionTaken(dayNumber: $dayNumber, phase: $phase, actionId: $actionId, category: $category, moneyDeltaRupiah: $moneyDeltaRupiah, energyDelta: $energyDelta, moodDelta: $moodDelta, relationshipsDelta: $relationshipsDelta)';
}


}

/// @nodoc
abstract mixin class $DailyActionTakenCopyWith<$Res> implements $RunLogEntryCopyWith<$Res> {
  factory $DailyActionTakenCopyWith(DailyActionTaken value, $Res Function(DailyActionTaken) _then) = _$DailyActionTakenCopyWithImpl;
@override @useResult
$Res call({
 int dayNumber, DayPhase phase, DailyActionId actionId, EventCategory category, int moneyDeltaRupiah, int energyDelta, int moodDelta, int relationshipsDelta
});




}
/// @nodoc
class _$DailyActionTakenCopyWithImpl<$Res>
    implements $DailyActionTakenCopyWith<$Res> {
  _$DailyActionTakenCopyWithImpl(this._self, this._then);

  final DailyActionTaken _self;
  final $Res Function(DailyActionTaken) _then;

/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = null,Object? phase = null,Object? actionId = null,Object? category = null,Object? moneyDeltaRupiah = null,Object? energyDelta = null,Object? moodDelta = null,Object? relationshipsDelta = null,}) {
  return _then(DailyActionTaken(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as DayPhase,actionId: null == actionId ? _self.actionId : actionId // ignore: cast_nullable_to_non_nullable
as DailyActionId,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as EventCategory,moneyDeltaRupiah: null == moneyDeltaRupiah ? _self.moneyDeltaRupiah : moneyDeltaRupiah // ignore: cast_nullable_to_non_nullable
as int,energyDelta: null == energyDelta ? _self.energyDelta : energyDelta // ignore: cast_nullable_to_non_nullable
as int,moodDelta: null == moodDelta ? _self.moodDelta : moodDelta // ignore: cast_nullable_to_non_nullable
as int,relationshipsDelta: null == relationshipsDelta ? _self.relationshipsDelta : relationshipsDelta // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class GoalDeposited implements RunLogEntry {
  const GoalDeposited({required this.dayNumber, required this.amountRupiah,  String? $type}): $type = $type ?? 'goalDeposited';
  factory GoalDeposited.fromJson(Map<String, dynamic> json) => _$GoalDepositedFromJson(json);

@override final  int dayNumber;
 final  int amountRupiah;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoalDepositedCopyWith<GoalDeposited> get copyWith => _$GoalDepositedCopyWithImpl<GoalDeposited>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GoalDepositedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GoalDeposited&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.amountRupiah, amountRupiah) || other.amountRupiah == amountRupiah));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dayNumber,amountRupiah);
}

@override
String toString() {
    return 'RunLogEntry.goalDeposited(dayNumber: $dayNumber, amountRupiah: $amountRupiah)';
}


}

/// @nodoc
abstract mixin class $GoalDepositedCopyWith<$Res> implements $RunLogEntryCopyWith<$Res> {
  factory $GoalDepositedCopyWith(GoalDeposited value, $Res Function(GoalDeposited) _then) = _$GoalDepositedCopyWithImpl;
@override @useResult
$Res call({
 int dayNumber, int amountRupiah
});




}
/// @nodoc
class _$GoalDepositedCopyWithImpl<$Res>
    implements $GoalDepositedCopyWith<$Res> {
  _$GoalDepositedCopyWithImpl(this._self, this._then);

  final GoalDeposited _self;
  final $Res Function(GoalDeposited) _then;

/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = null,Object? amountRupiah = null,}) {
  return _then(GoalDeposited(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,amountRupiah: null == amountRupiah ? _self.amountRupiah : amountRupiah // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class GoalReached implements RunLogEntry {
  const GoalReached({required this.dayNumber, required this.category, required this.priceRupiah, required this.energyDelta, required this.moodDelta, required this.relationshipsDelta,  String? $type}): $type = $type ?? 'goalReached';
  factory GoalReached.fromJson(Map<String, dynamic> json) => _$GoalReachedFromJson(json);

@override final  int dayNumber;
 final  EventCategory category;
 final  int priceRupiah;
 final  int energyDelta;
 final  int moodDelta;
 final  int relationshipsDelta;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoalReachedCopyWith<GoalReached> get copyWith => _$GoalReachedCopyWithImpl<GoalReached>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GoalReachedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GoalReached&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.category, category) || other.category == category)&&(identical(other.priceRupiah, priceRupiah) || other.priceRupiah == priceRupiah)&&(identical(other.energyDelta, energyDelta) || other.energyDelta == energyDelta)&&(identical(other.moodDelta, moodDelta) || other.moodDelta == moodDelta)&&(identical(other.relationshipsDelta, relationshipsDelta) || other.relationshipsDelta == relationshipsDelta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dayNumber,category,priceRupiah,energyDelta,moodDelta,relationshipsDelta);
}

@override
String toString() {
    return 'RunLogEntry.goalReached(dayNumber: $dayNumber, category: $category, priceRupiah: $priceRupiah, energyDelta: $energyDelta, moodDelta: $moodDelta, relationshipsDelta: $relationshipsDelta)';
}


}

/// @nodoc
abstract mixin class $GoalReachedCopyWith<$Res> implements $RunLogEntryCopyWith<$Res> {
  factory $GoalReachedCopyWith(GoalReached value, $Res Function(GoalReached) _then) = _$GoalReachedCopyWithImpl;
@override @useResult
$Res call({
 int dayNumber, EventCategory category, int priceRupiah, int energyDelta, int moodDelta, int relationshipsDelta
});




}
/// @nodoc
class _$GoalReachedCopyWithImpl<$Res>
    implements $GoalReachedCopyWith<$Res> {
  _$GoalReachedCopyWithImpl(this._self, this._then);

  final GoalReached _self;
  final $Res Function(GoalReached) _then;

/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = null,Object? category = null,Object? priceRupiah = null,Object? energyDelta = null,Object? moodDelta = null,Object? relationshipsDelta = null,}) {
  return _then(GoalReached(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as EventCategory,priceRupiah: null == priceRupiah ? _self.priceRupiah : priceRupiah // ignore: cast_nullable_to_non_nullable
as int,energyDelta: null == energyDelta ? _self.energyDelta : energyDelta // ignore: cast_nullable_to_non_nullable
as int,moodDelta: null == moodDelta ? _self.moodDelta : moodDelta // ignore: cast_nullable_to_non_nullable
as int,relationshipsDelta: null == relationshipsDelta ? _self.relationshipsDelta : relationshipsDelta // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class GoalSavingsWithdrawn implements RunLogEntry {
  const GoalSavingsWithdrawn({required this.dayNumber, required this.phase, required this.amountRupiah,  String? $type}): $type = $type ?? 'goalSavingsWithdrawn';
  factory GoalSavingsWithdrawn.fromJson(Map<String, dynamic> json) => _$GoalSavingsWithdrawnFromJson(json);

@override final  int dayNumber;
 final  DayPhase phase;
 final  int amountRupiah;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoalSavingsWithdrawnCopyWith<GoalSavingsWithdrawn> get copyWith => _$GoalSavingsWithdrawnCopyWithImpl<GoalSavingsWithdrawn>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GoalSavingsWithdrawnToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GoalSavingsWithdrawn&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.amountRupiah, amountRupiah) || other.amountRupiah == amountRupiah));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dayNumber,phase,amountRupiah);
}

@override
String toString() {
    return 'RunLogEntry.goalSavingsWithdrawn(dayNumber: $dayNumber, phase: $phase, amountRupiah: $amountRupiah)';
}


}

/// @nodoc
abstract mixin class $GoalSavingsWithdrawnCopyWith<$Res> implements $RunLogEntryCopyWith<$Res> {
  factory $GoalSavingsWithdrawnCopyWith(GoalSavingsWithdrawn value, $Res Function(GoalSavingsWithdrawn) _then) = _$GoalSavingsWithdrawnCopyWithImpl;
@override @useResult
$Res call({
 int dayNumber, DayPhase phase, int amountRupiah
});




}
/// @nodoc
class _$GoalSavingsWithdrawnCopyWithImpl<$Res>
    implements $GoalSavingsWithdrawnCopyWith<$Res> {
  _$GoalSavingsWithdrawnCopyWithImpl(this._self, this._then);

  final GoalSavingsWithdrawn _self;
  final $Res Function(GoalSavingsWithdrawn) _then;

/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = null,Object? phase = null,Object? amountRupiah = null,}) {
  return _then(GoalSavingsWithdrawn(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as DayPhase,amountRupiah: null == amountRupiah ? _self.amountRupiah : amountRupiah // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class GoalSavingsReturned implements RunLogEntry {
  const GoalSavingsReturned({required this.dayNumber, required this.amountRupiah,  String? $type}): $type = $type ?? 'goalSavingsReturned';
  factory GoalSavingsReturned.fromJson(Map<String, dynamic> json) => _$GoalSavingsReturnedFromJson(json);

@override final  int dayNumber;
 final  int amountRupiah;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoalSavingsReturnedCopyWith<GoalSavingsReturned> get copyWith => _$GoalSavingsReturnedCopyWithImpl<GoalSavingsReturned>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GoalSavingsReturnedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GoalSavingsReturned&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.amountRupiah, amountRupiah) || other.amountRupiah == amountRupiah));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dayNumber,amountRupiah);
}

@override
String toString() {
    return 'RunLogEntry.goalSavingsReturned(dayNumber: $dayNumber, amountRupiah: $amountRupiah)';
}


}

/// @nodoc
abstract mixin class $GoalSavingsReturnedCopyWith<$Res> implements $RunLogEntryCopyWith<$Res> {
  factory $GoalSavingsReturnedCopyWith(GoalSavingsReturned value, $Res Function(GoalSavingsReturned) _then) = _$GoalSavingsReturnedCopyWithImpl;
@override @useResult
$Res call({
 int dayNumber, int amountRupiah
});




}
/// @nodoc
class _$GoalSavingsReturnedCopyWithImpl<$Res>
    implements $GoalSavingsReturnedCopyWith<$Res> {
  _$GoalSavingsReturnedCopyWithImpl(this._self, this._then);

  final GoalSavingsReturned _self;
  final $Res Function(GoalSavingsReturned) _then;

/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = null,Object? amountRupiah = null,}) {
  return _then(GoalSavingsReturned(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,amountRupiah: null == amountRupiah ? _self.amountRupiah : amountRupiah // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class LoanTaken implements RunLogEntry {
  const LoanTaken({required this.dayNumber, required this.debtNumber, required this.loanProductId, required this.temptationType, required this.principalRupiah, required this.receivedRupiah,  String? $type}): $type = $type ?? 'loanTaken';
  factory LoanTaken.fromJson(Map<String, dynamic> json) => _$LoanTakenFromJson(json);

@override final  int dayNumber;
 final  int debtNumber;
 final  LoanProductId loanProductId;
 final  TemptationType temptationType;
 final  int principalRupiah;
 final  int receivedRupiah;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoanTakenCopyWith<LoanTaken> get copyWith => _$LoanTakenCopyWithImpl<LoanTaken>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoanTakenToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoanTaken&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.debtNumber, debtNumber) || other.debtNumber == debtNumber)&&(identical(other.loanProductId, loanProductId) || other.loanProductId == loanProductId)&&(identical(other.temptationType, temptationType) || other.temptationType == temptationType)&&(identical(other.principalRupiah, principalRupiah) || other.principalRupiah == principalRupiah)&&(identical(other.receivedRupiah, receivedRupiah) || other.receivedRupiah == receivedRupiah));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dayNumber,debtNumber,loanProductId,temptationType,principalRupiah,receivedRupiah);
}

@override
String toString() {
    return 'RunLogEntry.loanTaken(dayNumber: $dayNumber, debtNumber: $debtNumber, loanProductId: $loanProductId, temptationType: $temptationType, principalRupiah: $principalRupiah, receivedRupiah: $receivedRupiah)';
}


}

/// @nodoc
abstract mixin class $LoanTakenCopyWith<$Res> implements $RunLogEntryCopyWith<$Res> {
  factory $LoanTakenCopyWith(LoanTaken value, $Res Function(LoanTaken) _then) = _$LoanTakenCopyWithImpl;
@override @useResult
$Res call({
 int dayNumber, int debtNumber, LoanProductId loanProductId, TemptationType temptationType, int principalRupiah, int receivedRupiah
});




}
/// @nodoc
class _$LoanTakenCopyWithImpl<$Res>
    implements $LoanTakenCopyWith<$Res> {
  _$LoanTakenCopyWithImpl(this._self, this._then);

  final LoanTaken _self;
  final $Res Function(LoanTaken) _then;

/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = null,Object? debtNumber = null,Object? loanProductId = null,Object? temptationType = null,Object? principalRupiah = null,Object? receivedRupiah = null,}) {
  return _then(LoanTaken(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,debtNumber: null == debtNumber ? _self.debtNumber : debtNumber // ignore: cast_nullable_to_non_nullable
as int,loanProductId: null == loanProductId ? _self.loanProductId : loanProductId // ignore: cast_nullable_to_non_nullable
as LoanProductId,temptationType: null == temptationType ? _self.temptationType : temptationType // ignore: cast_nullable_to_non_nullable
as TemptationType,principalRupiah: null == principalRupiah ? _self.principalRupiah : principalRupiah // ignore: cast_nullable_to_non_nullable
as int,receivedRupiah: null == receivedRupiah ? _self.receivedRupiah : receivedRupiah // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class BetSettled implements RunLogEntry {
  const BetSettled({required this.dayNumber, required this.offerId, required this.stakeRupiah, required this.payoutRupiah,  String? $type}): $type = $type ?? 'betSettled';
  factory BetSettled.fromJson(Map<String, dynamic> json) => _$BetSettledFromJson(json);

@override final  int dayNumber;
 final  GamblingOfferId offerId;
 final  int stakeRupiah;
 final  int payoutRupiah;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BetSettledCopyWith<BetSettled> get copyWith => _$BetSettledCopyWithImpl<BetSettled>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BetSettledToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BetSettled&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.offerId, offerId) || other.offerId == offerId)&&(identical(other.stakeRupiah, stakeRupiah) || other.stakeRupiah == stakeRupiah)&&(identical(other.payoutRupiah, payoutRupiah) || other.payoutRupiah == payoutRupiah));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dayNumber,offerId,stakeRupiah,payoutRupiah);
}

@override
String toString() {
    return 'RunLogEntry.betSettled(dayNumber: $dayNumber, offerId: $offerId, stakeRupiah: $stakeRupiah, payoutRupiah: $payoutRupiah)';
}


}

/// @nodoc
abstract mixin class $BetSettledCopyWith<$Res> implements $RunLogEntryCopyWith<$Res> {
  factory $BetSettledCopyWith(BetSettled value, $Res Function(BetSettled) _then) = _$BetSettledCopyWithImpl;
@override @useResult
$Res call({
 int dayNumber, GamblingOfferId offerId, int stakeRupiah, int payoutRupiah
});




}
/// @nodoc
class _$BetSettledCopyWithImpl<$Res>
    implements $BetSettledCopyWith<$Res> {
  _$BetSettledCopyWithImpl(this._self, this._then);

  final BetSettled _self;
  final $Res Function(BetSettled) _then;

/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = null,Object? offerId = null,Object? stakeRupiah = null,Object? payoutRupiah = null,}) {
  return _then(BetSettled(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,offerId: null == offerId ? _self.offerId : offerId // ignore: cast_nullable_to_non_nullable
as GamblingOfferId,stakeRupiah: null == stakeRupiah ? _self.stakeRupiah : stakeRupiah // ignore: cast_nullable_to_non_nullable
as int,payoutRupiah: null == payoutRupiah ? _self.payoutRupiah : payoutRupiah // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class InvestmentCollapsed implements RunLogEntry {
  const InvestmentCollapsed({required this.dayNumber, required this.schemeId, required this.lostRupiah,  String? $type}): $type = $type ?? 'investmentCollapsed';
  factory InvestmentCollapsed.fromJson(Map<String, dynamic> json) => _$InvestmentCollapsedFromJson(json);

@override final  int dayNumber;
 final  InvestmentSchemeId schemeId;
 final  int lostRupiah;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvestmentCollapsedCopyWith<InvestmentCollapsed> get copyWith => _$InvestmentCollapsedCopyWithImpl<InvestmentCollapsed>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvestmentCollapsedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InvestmentCollapsed&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.schemeId, schemeId) || other.schemeId == schemeId)&&(identical(other.lostRupiah, lostRupiah) || other.lostRupiah == lostRupiah));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dayNumber,schemeId,lostRupiah);
}

@override
String toString() {
    return 'RunLogEntry.investmentCollapsed(dayNumber: $dayNumber, schemeId: $schemeId, lostRupiah: $lostRupiah)';
}


}

/// @nodoc
abstract mixin class $InvestmentCollapsedCopyWith<$Res> implements $RunLogEntryCopyWith<$Res> {
  factory $InvestmentCollapsedCopyWith(InvestmentCollapsed value, $Res Function(InvestmentCollapsed) _then) = _$InvestmentCollapsedCopyWithImpl;
@override @useResult
$Res call({
 int dayNumber, InvestmentSchemeId schemeId, int lostRupiah
});




}
/// @nodoc
class _$InvestmentCollapsedCopyWithImpl<$Res>
    implements $InvestmentCollapsedCopyWith<$Res> {
  _$InvestmentCollapsedCopyWithImpl(this._self, this._then);

  final InvestmentCollapsed _self;
  final $Res Function(InvestmentCollapsed) _then;

/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = null,Object? schemeId = null,Object? lostRupiah = null,}) {
  return _then(InvestmentCollapsed(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,schemeId: null == schemeId ? _self.schemeId : schemeId // ignore: cast_nullable_to_non_nullable
as InvestmentSchemeId,lostRupiah: null == lostRupiah ? _self.lostRupiah : lostRupiah // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class InterestCharged implements RunLogEntry {
  const InterestCharged({required this.dayNumber, required this.debtNumber, required this.amountRupiah,  String? $type}): $type = $type ?? 'interestCharged';
  factory InterestCharged.fromJson(Map<String, dynamic> json) => _$InterestChargedFromJson(json);

@override final  int dayNumber;
 final  int debtNumber;
 final  int amountRupiah;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InterestChargedCopyWith<InterestCharged> get copyWith => _$InterestChargedCopyWithImpl<InterestCharged>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InterestChargedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InterestCharged&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.debtNumber, debtNumber) || other.debtNumber == debtNumber)&&(identical(other.amountRupiah, amountRupiah) || other.amountRupiah == amountRupiah));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dayNumber,debtNumber,amountRupiah);
}

@override
String toString() {
    return 'RunLogEntry.interestCharged(dayNumber: $dayNumber, debtNumber: $debtNumber, amountRupiah: $amountRupiah)';
}


}

/// @nodoc
abstract mixin class $InterestChargedCopyWith<$Res> implements $RunLogEntryCopyWith<$Res> {
  factory $InterestChargedCopyWith(InterestCharged value, $Res Function(InterestCharged) _then) = _$InterestChargedCopyWithImpl;
@override @useResult
$Res call({
 int dayNumber, int debtNumber, int amountRupiah
});




}
/// @nodoc
class _$InterestChargedCopyWithImpl<$Res>
    implements $InterestChargedCopyWith<$Res> {
  _$InterestChargedCopyWithImpl(this._self, this._then);

  final InterestCharged _self;
  final $Res Function(InterestCharged) _then;

/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = null,Object? debtNumber = null,Object? amountRupiah = null,}) {
  return _then(InterestCharged(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,debtNumber: null == debtNumber ? _self.debtNumber : debtNumber // ignore: cast_nullable_to_non_nullable
as int,amountRupiah: null == amountRupiah ? _self.amountRupiah : amountRupiah // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class LateFeeCharged implements RunLogEntry {
  const LateFeeCharged({required this.dayNumber, required this.debtNumber, required this.amountRupiah,  String? $type}): $type = $type ?? 'lateFeeCharged';
  factory LateFeeCharged.fromJson(Map<String, dynamic> json) => _$LateFeeChargedFromJson(json);

@override final  int dayNumber;
 final  int debtNumber;
 final  int amountRupiah;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LateFeeChargedCopyWith<LateFeeCharged> get copyWith => _$LateFeeChargedCopyWithImpl<LateFeeCharged>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LateFeeChargedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LateFeeCharged&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.debtNumber, debtNumber) || other.debtNumber == debtNumber)&&(identical(other.amountRupiah, amountRupiah) || other.amountRupiah == amountRupiah));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dayNumber,debtNumber,amountRupiah);
}

@override
String toString() {
    return 'RunLogEntry.lateFeeCharged(dayNumber: $dayNumber, debtNumber: $debtNumber, amountRupiah: $amountRupiah)';
}


}

/// @nodoc
abstract mixin class $LateFeeChargedCopyWith<$Res> implements $RunLogEntryCopyWith<$Res> {
  factory $LateFeeChargedCopyWith(LateFeeCharged value, $Res Function(LateFeeCharged) _then) = _$LateFeeChargedCopyWithImpl;
@override @useResult
$Res call({
 int dayNumber, int debtNumber, int amountRupiah
});




}
/// @nodoc
class _$LateFeeChargedCopyWithImpl<$Res>
    implements $LateFeeChargedCopyWith<$Res> {
  _$LateFeeChargedCopyWithImpl(this._self, this._then);

  final LateFeeCharged _self;
  final $Res Function(LateFeeCharged) _then;

/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = null,Object? debtNumber = null,Object? amountRupiah = null,}) {
  return _then(LateFeeCharged(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,debtNumber: null == debtNumber ? _self.debtNumber : debtNumber // ignore: cast_nullable_to_non_nullable
as int,amountRupiah: null == amountRupiah ? _self.amountRupiah : amountRupiah // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class DebtRepaid implements RunLogEntry {
  const DebtRepaid({required this.dayNumber, required this.debtNumber, required this.amountRupiah, this.remainingInstallments = 0,  String? $type}): $type = $type ?? 'debtRepaid';
  factory DebtRepaid.fromJson(Map<String, dynamic> json) => _$DebtRepaidFromJson(json);

@override final  int dayNumber;
 final  int debtNumber;
 final  int amountRupiah;
@JsonKey() final  int remainingInstallments;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DebtRepaidCopyWith<DebtRepaid> get copyWith => _$DebtRepaidCopyWithImpl<DebtRepaid>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DebtRepaidToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DebtRepaid&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.debtNumber, debtNumber) || other.debtNumber == debtNumber)&&(identical(other.amountRupiah, amountRupiah) || other.amountRupiah == amountRupiah)&&(identical(other.remainingInstallments, remainingInstallments) || other.remainingInstallments == remainingInstallments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dayNumber,debtNumber,amountRupiah,remainingInstallments);
}

@override
String toString() {
    return 'RunLogEntry.debtRepaid(dayNumber: $dayNumber, debtNumber: $debtNumber, amountRupiah: $amountRupiah, remainingInstallments: $remainingInstallments)';
}


}

/// @nodoc
abstract mixin class $DebtRepaidCopyWith<$Res> implements $RunLogEntryCopyWith<$Res> {
  factory $DebtRepaidCopyWith(DebtRepaid value, $Res Function(DebtRepaid) _then) = _$DebtRepaidCopyWithImpl;
@override @useResult
$Res call({
 int dayNumber, int debtNumber, int amountRupiah, int remainingInstallments
});




}
/// @nodoc
class _$DebtRepaidCopyWithImpl<$Res>
    implements $DebtRepaidCopyWith<$Res> {
  _$DebtRepaidCopyWithImpl(this._self, this._then);

  final DebtRepaid _self;
  final $Res Function(DebtRepaid) _then;

/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = null,Object? debtNumber = null,Object? amountRupiah = null,Object? remainingInstallments = null,}) {
  return _then(DebtRepaid(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,debtNumber: null == debtNumber ? _self.debtNumber : debtNumber // ignore: cast_nullable_to_non_nullable
as int,amountRupiah: null == amountRupiah ? _self.amountRupiah : amountRupiah // ignore: cast_nullable_to_non_nullable
as int,remainingInstallments: null == remainingInstallments ? _self.remainingInstallments : remainingInstallments // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class DebtPaymentMissed implements RunLogEntry {
  const DebtPaymentMissed({required this.dayNumber, required this.debtNumber, required this.amountDueRupiah,  String? $type}): $type = $type ?? 'debtPaymentMissed';
  factory DebtPaymentMissed.fromJson(Map<String, dynamic> json) => _$DebtPaymentMissedFromJson(json);

@override final  int dayNumber;
 final  int debtNumber;
 final  int amountDueRupiah;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DebtPaymentMissedCopyWith<DebtPaymentMissed> get copyWith => _$DebtPaymentMissedCopyWithImpl<DebtPaymentMissed>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DebtPaymentMissedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DebtPaymentMissed&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.debtNumber, debtNumber) || other.debtNumber == debtNumber)&&(identical(other.amountDueRupiah, amountDueRupiah) || other.amountDueRupiah == amountDueRupiah));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dayNumber,debtNumber,amountDueRupiah);
}

@override
String toString() {
    return 'RunLogEntry.debtPaymentMissed(dayNumber: $dayNumber, debtNumber: $debtNumber, amountDueRupiah: $amountDueRupiah)';
}


}

/// @nodoc
abstract mixin class $DebtPaymentMissedCopyWith<$Res> implements $RunLogEntryCopyWith<$Res> {
  factory $DebtPaymentMissedCopyWith(DebtPaymentMissed value, $Res Function(DebtPaymentMissed) _then) = _$DebtPaymentMissedCopyWithImpl;
@override @useResult
$Res call({
 int dayNumber, int debtNumber, int amountDueRupiah
});




}
/// @nodoc
class _$DebtPaymentMissedCopyWithImpl<$Res>
    implements $DebtPaymentMissedCopyWith<$Res> {
  _$DebtPaymentMissedCopyWithImpl(this._self, this._then);

  final DebtPaymentMissed _self;
  final $Res Function(DebtPaymentMissed) _then;

/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = null,Object? debtNumber = null,Object? amountDueRupiah = null,}) {
  return _then(DebtPaymentMissed(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,debtNumber: null == debtNumber ? _self.debtNumber : debtNumber // ignore: cast_nullable_to_non_nullable
as int,amountDueRupiah: null == amountDueRupiah ? _self.amountDueRupiah : amountDueRupiah // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class CreditScoreChanged implements RunLogEntry {
  const CreditScoreChanged({required this.dayNumber, this.previousScore, required this.newScore,  String? $type}): $type = $type ?? 'creditScoreChanged';
  factory CreditScoreChanged.fromJson(Map<String, dynamic> json) => _$CreditScoreChangedFromJson(json);

@override final  int dayNumber;
 final  int? previousScore;
 final  int newScore;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreditScoreChangedCopyWith<CreditScoreChanged> get copyWith => _$CreditScoreChangedCopyWithImpl<CreditScoreChanged>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreditScoreChangedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CreditScoreChanged&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.previousScore, previousScore) || other.previousScore == previousScore)&&(identical(other.newScore, newScore) || other.newScore == newScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dayNumber,previousScore,newScore);
}

@override
String toString() {
    return 'RunLogEntry.creditScoreChanged(dayNumber: $dayNumber, previousScore: $previousScore, newScore: $newScore)';
}


}

/// @nodoc
abstract mixin class $CreditScoreChangedCopyWith<$Res> implements $RunLogEntryCopyWith<$Res> {
  factory $CreditScoreChangedCopyWith(CreditScoreChanged value, $Res Function(CreditScoreChanged) _then) = _$CreditScoreChangedCopyWithImpl;
@override @useResult
$Res call({
 int dayNumber, int? previousScore, int newScore
});




}
/// @nodoc
class _$CreditScoreChangedCopyWithImpl<$Res>
    implements $CreditScoreChangedCopyWith<$Res> {
  _$CreditScoreChangedCopyWithImpl(this._self, this._then);

  final CreditScoreChanged _self;
  final $Res Function(CreditScoreChanged) _then;

/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = null,Object? previousScore = freezed,Object? newScore = null,}) {
  return _then(CreditScoreChanged(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,previousScore: freezed == previousScore ? _self.previousScore : previousScore // ignore: cast_nullable_to_non_nullable
as int?,newScore: null == newScore ? _self.newScore : newScore // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ForcedEventScheduled implements RunLogEntry {
  const ForcedEventScheduled({required this.dayNumber, required this.eventId, required this.dueDay,  String? $type}): $type = $type ?? 'forcedEventScheduled';
  factory ForcedEventScheduled.fromJson(Map<String, dynamic> json) => _$ForcedEventScheduledFromJson(json);

@override final  int dayNumber;
 final  EventId eventId;
 final  int dueDay;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ForcedEventScheduledCopyWith<ForcedEventScheduled> get copyWith => _$ForcedEventScheduledCopyWithImpl<ForcedEventScheduled>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ForcedEventScheduledToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ForcedEventScheduled&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.dueDay, dueDay) || other.dueDay == dueDay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dayNumber,eventId,dueDay);
}

@override
String toString() {
    return 'RunLogEntry.forcedEventScheduled(dayNumber: $dayNumber, eventId: $eventId, dueDay: $dueDay)';
}


}

/// @nodoc
abstract mixin class $ForcedEventScheduledCopyWith<$Res> implements $RunLogEntryCopyWith<$Res> {
  factory $ForcedEventScheduledCopyWith(ForcedEventScheduled value, $Res Function(ForcedEventScheduled) _then) = _$ForcedEventScheduledCopyWithImpl;
@override @useResult
$Res call({
 int dayNumber, EventId eventId, int dueDay
});




}
/// @nodoc
class _$ForcedEventScheduledCopyWithImpl<$Res>
    implements $ForcedEventScheduledCopyWith<$Res> {
  _$ForcedEventScheduledCopyWithImpl(this._self, this._then);

  final ForcedEventScheduled _self;
  final $Res Function(ForcedEventScheduled) _then;

/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = null,Object? eventId = null,Object? dueDay = null,}) {
  return _then(ForcedEventScheduled(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as EventId,dueDay: null == dueDay ? _self.dueDay : dueDay // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class RunEnded implements RunLogEntry {
  const RunEnded({required this.dayNumber, required this.endingType,  String? $type}): $type = $type ?? 'runEnded';
  factory RunEnded.fromJson(Map<String, dynamic> json) => _$RunEndedFromJson(json);

@override final  int dayNumber;
 final  EndingType endingType;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RunEndedCopyWith<RunEnded> get copyWith => _$RunEndedCopyWithImpl<RunEnded>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RunEndedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RunEnded&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.endingType, endingType) || other.endingType == endingType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dayNumber,endingType);
}

@override
String toString() {
    return 'RunLogEntry.runEnded(dayNumber: $dayNumber, endingType: $endingType)';
}


}

/// @nodoc
abstract mixin class $RunEndedCopyWith<$Res> implements $RunLogEntryCopyWith<$Res> {
  factory $RunEndedCopyWith(RunEnded value, $Res Function(RunEnded) _then) = _$RunEndedCopyWithImpl;
@override @useResult
$Res call({
 int dayNumber, EndingType endingType
});




}
/// @nodoc
class _$RunEndedCopyWithImpl<$Res>
    implements $RunEndedCopyWith<$Res> {
  _$RunEndedCopyWithImpl(this._self, this._then);

  final RunEnded _self;
  final $Res Function(RunEnded) _then;

/// Create a copy of RunLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = null,Object? endingType = null,}) {
  return _then(RunEnded(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,endingType: null == endingType ? _self.endingType : endingType // ignore: cast_nullable_to_non_nullable
as EndingType,
  ));
}


}

// dart format on
