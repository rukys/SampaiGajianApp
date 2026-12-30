// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GameState {

 LevelId get levelId; int get dayNumber; DayPhase get phase; PlayerStats get stats; int get salaryRupiah; List<String> get flags; DebtLedger get debtLedger; List<Investment> get investments; List<ScheduledFollowUp> get scheduledFollowUps; Map<String, int> get occurrencesByEventId; List<EventId> get drawnTodayEventIds; List<EventId> get pendingEventIds; List<DailyRoutine> get routines; Map<String, int> get coveredDayByRoutineId; int get lastDailyActionDay; Map<String, int> get usesByDailyActionId; int get goalSavingsRupiah; int get reachedGoalCount; int get rngState; int get betRngState; EndingType? get ending;
/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameStateCopyWith<GameState> get copyWith => _$GameStateCopyWithImpl<GameState>(this as GameState, _$identity);

  /// Serializes this GameState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GameState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameState&&(identical(other.levelId, _this.levelId) || other.levelId == _this.levelId)&&(identical(other.dayNumber, _this.dayNumber) || other.dayNumber == _this.dayNumber)&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&(identical(other.stats, _this.stats) || other.stats == _this.stats)&&(identical(other.salaryRupiah, _this.salaryRupiah) || other.salaryRupiah == _this.salaryRupiah)&&const DeepCollectionEquality().equals(other.flags, _this.flags)&&(identical(other.debtLedger, _this.debtLedger) || other.debtLedger == _this.debtLedger)&&const DeepCollectionEquality().equals(other.investments, _this.investments)&&const DeepCollectionEquality().equals(other.scheduledFollowUps, _this.scheduledFollowUps)&&const DeepCollectionEquality().equals(other.occurrencesByEventId, _this.occurrencesByEventId)&&const DeepCollectionEquality().equals(other.drawnTodayEventIds, _this.drawnTodayEventIds)&&const DeepCollectionEquality().equals(other.pendingEventIds, _this.pendingEventIds)&&const DeepCollectionEquality().equals(other.routines, _this.routines)&&const DeepCollectionEquality().equals(other.coveredDayByRoutineId, _this.coveredDayByRoutineId)&&(identical(other.lastDailyActionDay, _this.lastDailyActionDay) || other.lastDailyActionDay == _this.lastDailyActionDay)&&const DeepCollectionEquality().equals(other.usesByDailyActionId, _this.usesByDailyActionId)&&(identical(other.goalSavingsRupiah, _this.goalSavingsRupiah) || other.goalSavingsRupiah == _this.goalSavingsRupiah)&&(identical(other.reachedGoalCount, _this.reachedGoalCount) || other.reachedGoalCount == _this.reachedGoalCount)&&(identical(other.rngState, _this.rngState) || other.rngState == _this.rngState)&&(identical(other.betRngState, _this.betRngState) || other.betRngState == _this.betRngState)&&(identical(other.ending, _this.ending) || other.ending == _this.ending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GameState;
  return Object.hashAll([runtimeType,_this.levelId,_this.dayNumber,_this.phase,_this.stats,_this.salaryRupiah,const DeepCollectionEquality().hash(_this.flags),_this.debtLedger,const DeepCollectionEquality().hash(_this.investments),const DeepCollectionEquality().hash(_this.scheduledFollowUps),const DeepCollectionEquality().hash(_this.occurrencesByEventId),const DeepCollectionEquality().hash(_this.drawnTodayEventIds),const DeepCollectionEquality().hash(_this.pendingEventIds),const DeepCollectionEquality().hash(_this.routines),const DeepCollectionEquality().hash(_this.coveredDayByRoutineId),_this.lastDailyActionDay,const DeepCollectionEquality().hash(_this.usesByDailyActionId),_this.goalSavingsRupiah,_this.reachedGoalCount,_this.rngState,_this.betRngState,_this.ending]);
}

@override
String toString() {
  final _this = this as GameState;
  return 'GameState(levelId: ${_this.levelId}, dayNumber: ${_this.dayNumber}, phase: ${_this.phase}, stats: ${_this.stats}, salaryRupiah: ${_this.salaryRupiah}, flags: ${_this.flags}, debtLedger: ${_this.debtLedger}, investments: ${_this.investments}, scheduledFollowUps: ${_this.scheduledFollowUps}, occurrencesByEventId: ${_this.occurrencesByEventId}, drawnTodayEventIds: ${_this.drawnTodayEventIds}, pendingEventIds: ${_this.pendingEventIds}, routines: ${_this.routines}, coveredDayByRoutineId: ${_this.coveredDayByRoutineId}, lastDailyActionDay: ${_this.lastDailyActionDay}, usesByDailyActionId: ${_this.usesByDailyActionId}, goalSavingsRupiah: ${_this.goalSavingsRupiah}, reachedGoalCount: ${_this.reachedGoalCount}, rngState: ${_this.rngState}, betRngState: ${_this.betRngState}, ending: ${_this.ending})';
}


}

/// @nodoc
abstract mixin class $GameStateCopyWith<$Res>  {
  factory $GameStateCopyWith(GameState value, $Res Function(GameState) _then) = _$GameStateCopyWithImpl;
@useResult
$Res call({
 LevelId levelId, int dayNumber, DayPhase phase, PlayerStats stats, int salaryRupiah, List<String> flags, DebtLedger debtLedger, List<Investment> investments, List<ScheduledFollowUp> scheduledFollowUps, Map<String, int> occurrencesByEventId, List<EventId> drawnTodayEventIds, List<EventId> pendingEventIds, List<DailyRoutine> routines, Map<String, int> coveredDayByRoutineId, int lastDailyActionDay, Map<String, int> usesByDailyActionId, int goalSavingsRupiah, int reachedGoalCount, int rngState, int betRngState, EndingType? ending
});


$PlayerStatsCopyWith<$Res> get stats;$DebtLedgerCopyWith<$Res> get debtLedger;

}
/// @nodoc
class _$GameStateCopyWithImpl<$Res>
    implements $GameStateCopyWith<$Res> {
  _$GameStateCopyWithImpl(this._self, this._then);

  final GameState _self;
  final $Res Function(GameState) _then;

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? levelId = null,Object? dayNumber = null,Object? phase = null,Object? stats = null,Object? salaryRupiah = null,Object? flags = null,Object? debtLedger = null,Object? investments = null,Object? scheduledFollowUps = null,Object? occurrencesByEventId = null,Object? drawnTodayEventIds = null,Object? pendingEventIds = null,Object? routines = null,Object? coveredDayByRoutineId = null,Object? lastDailyActionDay = null,Object? usesByDailyActionId = null,Object? goalSavingsRupiah = null,Object? reachedGoalCount = null,Object? rngState = null,Object? betRngState = null,Object? ending = freezed,}) {
  return _then(GameState(
levelId: null == levelId ? _self.levelId : levelId // ignore: cast_nullable_to_non_nullable
as LevelId,dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as DayPhase,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as PlayerStats,salaryRupiah: null == salaryRupiah ? _self.salaryRupiah : salaryRupiah // ignore: cast_nullable_to_non_nullable
as int,flags: null == flags ? _self.flags : flags // ignore: cast_nullable_to_non_nullable
as List<String>,debtLedger: null == debtLedger ? _self.debtLedger : debtLedger // ignore: cast_nullable_to_non_nullable
as DebtLedger,investments: null == investments ? _self.investments : investments // ignore: cast_nullable_to_non_nullable
as List<Investment>,scheduledFollowUps: null == scheduledFollowUps ? _self.scheduledFollowUps : scheduledFollowUps // ignore: cast_nullable_to_non_nullable
as List<ScheduledFollowUp>,occurrencesByEventId: null == occurrencesByEventId ? _self.occurrencesByEventId : occurrencesByEventId // ignore: cast_nullable_to_non_nullable
as Map<String, int>,drawnTodayEventIds: null == drawnTodayEventIds ? _self.drawnTodayEventIds : drawnTodayEventIds // ignore: cast_nullable_to_non_nullable
as List<EventId>,pendingEventIds: null == pendingEventIds ? _self.pendingEventIds : pendingEventIds // ignore: cast_nullable_to_non_nullable
as List<EventId>,routines: null == routines ? _self.routines : routines // ignore: cast_nullable_to_non_nullable
as List<DailyRoutine>,coveredDayByRoutineId: null == coveredDayByRoutineId ? _self.coveredDayByRoutineId : coveredDayByRoutineId // ignore: cast_nullable_to_non_nullable
as Map<String, int>,lastDailyActionDay: null == lastDailyActionDay ? _self.lastDailyActionDay : lastDailyActionDay // ignore: cast_nullable_to_non_nullable
as int,usesByDailyActionId: null == usesByDailyActionId ? _self.usesByDailyActionId : usesByDailyActionId // ignore: cast_nullable_to_non_nullable
as Map<String, int>,goalSavingsRupiah: null == goalSavingsRupiah ? _self.goalSavingsRupiah : goalSavingsRupiah // ignore: cast_nullable_to_non_nullable
as int,reachedGoalCount: null == reachedGoalCount ? _self.reachedGoalCount : reachedGoalCount // ignore: cast_nullable_to_non_nullable
as int,rngState: null == rngState ? _self.rngState : rngState // ignore: cast_nullable_to_non_nullable
as int,betRngState: null == betRngState ? _self.betRngState : betRngState // ignore: cast_nullable_to_non_nullable
as int,ending: freezed == ending ? _self.ending : ending // ignore: cast_nullable_to_non_nullable
as EndingType?,
  ));
}
/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlayerStatsCopyWith<$Res> get stats {
  
  return $PlayerStatsCopyWith<$Res>(_self.stats, (value) {
    return _then(_self.copyWith(stats: value));
  });
}/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DebtLedgerCopyWith<$Res> get debtLedger {
  
  return $DebtLedgerCopyWith<$Res>(_self.debtLedger, (value) {
    return _then(_self.copyWith(debtLedger: value));
  });
}
}


/// Adds pattern-matching-related methods to [GameState].
extension GameStatePatterns on GameState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameState value)  $default,){
final _that = this;
switch (_that) {
case _GameState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameState value)?  $default,){
final _that = this;
switch (_that) {
case _GameState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LevelId levelId,  int dayNumber,  DayPhase phase,  PlayerStats stats,  int salaryRupiah,  List<String> flags,  DebtLedger debtLedger,  List<Investment> investments,  List<ScheduledFollowUp> scheduledFollowUps,  Map<String, int> occurrencesByEventId,  List<EventId> drawnTodayEventIds,  List<EventId> pendingEventIds,  List<DailyRoutine> routines,  Map<String, int> coveredDayByRoutineId,  int lastDailyActionDay,  Map<String, int> usesByDailyActionId,  int goalSavingsRupiah,  int reachedGoalCount,  int rngState,  int betRngState,  EndingType? ending)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameState() when $default != null:
return $default(_that.levelId,_that.dayNumber,_that.phase,_that.stats,_that.salaryRupiah,_that.flags,_that.debtLedger,_that.investments,_that.scheduledFollowUps,_that.occurrencesByEventId,_that.drawnTodayEventIds,_that.pendingEventIds,_that.routines,_that.coveredDayByRoutineId,_that.lastDailyActionDay,_that.usesByDailyActionId,_that.goalSavingsRupiah,_that.reachedGoalCount,_that.rngState,_that.betRngState,_that.ending);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LevelId levelId,  int dayNumber,  DayPhase phase,  PlayerStats stats,  int salaryRupiah,  List<String> flags,  DebtLedger debtLedger,  List<Investment> investments,  List<ScheduledFollowUp> scheduledFollowUps,  Map<String, int> occurrencesByEventId,  List<EventId> drawnTodayEventIds,  List<EventId> pendingEventIds,  List<DailyRoutine> routines,  Map<String, int> coveredDayByRoutineId,  int lastDailyActionDay,  Map<String, int> usesByDailyActionId,  int goalSavingsRupiah,  int reachedGoalCount,  int rngState,  int betRngState,  EndingType? ending)  $default,) {final _that = this;
switch (_that) {
case _GameState():
return $default(_that.levelId,_that.dayNumber,_that.phase,_that.stats,_that.salaryRupiah,_that.flags,_that.debtLedger,_that.investments,_that.scheduledFollowUps,_that.occurrencesByEventId,_that.drawnTodayEventIds,_that.pendingEventIds,_that.routines,_that.coveredDayByRoutineId,_that.lastDailyActionDay,_that.usesByDailyActionId,_that.goalSavingsRupiah,_that.reachedGoalCount,_that.rngState,_that.betRngState,_that.ending);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LevelId levelId,  int dayNumber,  DayPhase phase,  PlayerStats stats,  int salaryRupiah,  List<String> flags,  DebtLedger debtLedger,  List<Investment> investments,  List<ScheduledFollowUp> scheduledFollowUps,  Map<String, int> occurrencesByEventId,  List<EventId> drawnTodayEventIds,  List<EventId> pendingEventIds,  List<DailyRoutine> routines,  Map<String, int> coveredDayByRoutineId,  int lastDailyActionDay,  Map<String, int> usesByDailyActionId,  int goalSavingsRupiah,  int reachedGoalCount,  int rngState,  int betRngState,  EndingType? ending)?  $default,) {final _that = this;
switch (_that) {
case _GameState() when $default != null:
return $default(_that.levelId,_that.dayNumber,_that.phase,_that.stats,_that.salaryRupiah,_that.flags,_that.debtLedger,_that.investments,_that.scheduledFollowUps,_that.occurrencesByEventId,_that.drawnTodayEventIds,_that.pendingEventIds,_that.routines,_that.coveredDayByRoutineId,_that.lastDailyActionDay,_that.usesByDailyActionId,_that.goalSavingsRupiah,_that.reachedGoalCount,_that.rngState,_that.betRngState,_that.ending);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameState extends GameState {
  const _GameState({required this.levelId, required this.dayNumber, required this.phase, required this.stats, required this.salaryRupiah,  List<String> flags = const <String>[], this.debtLedger = const DebtLedger(),  List<Investment> investments = const <Investment>[],  List<ScheduledFollowUp> scheduledFollowUps = const <ScheduledFollowUp>[],  Map<String, int> occurrencesByEventId = const <String, int>{},  List<EventId> drawnTodayEventIds = const <EventId>[],  List<EventId> pendingEventIds = const <EventId>[],  List<DailyRoutine> routines = const <DailyRoutine>[],  Map<String, int> coveredDayByRoutineId = const <String, int>{}, this.lastDailyActionDay = 0,  Map<String, int> usesByDailyActionId = const <String, int>{}, this.goalSavingsRupiah = 0, this.reachedGoalCount = 0, required this.rngState, this.betRngState = 0, this.ending}): _flags = flags,_investments = investments,_scheduledFollowUps = scheduledFollowUps,_occurrencesByEventId = occurrencesByEventId,_drawnTodayEventIds = drawnTodayEventIds,_pendingEventIds = pendingEventIds,_routines = routines,_coveredDayByRoutineId = coveredDayByRoutineId,_usesByDailyActionId = usesByDailyActionId,super._();
  factory _GameState.fromJson(Map<String, dynamic> json) => _$GameStateFromJson(json);

@override final  LevelId levelId;
@override final  int dayNumber;
@override final  DayPhase phase;
@override final  PlayerStats stats;
@override final  int salaryRupiah;
 final  List<String> _flags;
@override@JsonKey() List<String> get flags {
  if (_flags is EqualUnmodifiableListView) return _flags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_flags);
}

@override@JsonKey() final  DebtLedger debtLedger;
 final  List<Investment> _investments;
@override@JsonKey() List<Investment> get investments {
  if (_investments is EqualUnmodifiableListView) return _investments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_investments);
}

 final  List<ScheduledFollowUp> _scheduledFollowUps;
@override@JsonKey() List<ScheduledFollowUp> get scheduledFollowUps {
  if (_scheduledFollowUps is EqualUnmodifiableListView) return _scheduledFollowUps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scheduledFollowUps);
}

 final  Map<String, int> _occurrencesByEventId;
@override@JsonKey() Map<String, int> get occurrencesByEventId {
  if (_occurrencesByEventId is EqualUnmodifiableMapView) return _occurrencesByEventId;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_occurrencesByEventId);
}

 final  List<EventId> _drawnTodayEventIds;
@override@JsonKey() List<EventId> get drawnTodayEventIds {
  if (_drawnTodayEventIds is EqualUnmodifiableListView) return _drawnTodayEventIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_drawnTodayEventIds);
}

 final  List<EventId> _pendingEventIds;
@override@JsonKey() List<EventId> get pendingEventIds {
  if (_pendingEventIds is EqualUnmodifiableListView) return _pendingEventIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pendingEventIds);
}

 final  List<DailyRoutine> _routines;
@override@JsonKey() List<DailyRoutine> get routines {
  if (_routines is EqualUnmodifiableListView) return _routines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_routines);
}

 final  Map<String, int> _coveredDayByRoutineId;
@override@JsonKey() Map<String, int> get coveredDayByRoutineId {
  if (_coveredDayByRoutineId is EqualUnmodifiableMapView) return _coveredDayByRoutineId;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_coveredDayByRoutineId);
}

@override@JsonKey() final  int lastDailyActionDay;
 final  Map<String, int> _usesByDailyActionId;
@override@JsonKey() Map<String, int> get usesByDailyActionId {
  if (_usesByDailyActionId is EqualUnmodifiableMapView) return _usesByDailyActionId;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_usesByDailyActionId);
}

@override@JsonKey() final  int goalSavingsRupiah;
@override@JsonKey() final  int reachedGoalCount;
@override final  int rngState;
@override@JsonKey() final  int betRngState;
@override final  EndingType? ending;

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameStateCopyWith<_GameState> get copyWith => __$GameStateCopyWithImpl<_GameState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameStateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameState&&(identical(other.levelId, levelId) || other.levelId == levelId)&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.stats, stats) || other.stats == stats)&&(identical(other.salaryRupiah, salaryRupiah) || other.salaryRupiah == salaryRupiah)&&const DeepCollectionEquality().equals(other.flags, _flags)&&(identical(other.debtLedger, debtLedger) || other.debtLedger == debtLedger)&&const DeepCollectionEquality().equals(other.investments, _investments)&&const DeepCollectionEquality().equals(other.scheduledFollowUps, _scheduledFollowUps)&&const DeepCollectionEquality().equals(other.occurrencesByEventId, _occurrencesByEventId)&&const DeepCollectionEquality().equals(other.drawnTodayEventIds, _drawnTodayEventIds)&&const DeepCollectionEquality().equals(other.pendingEventIds, _pendingEventIds)&&const DeepCollectionEquality().equals(other.routines, _routines)&&const DeepCollectionEquality().equals(other.coveredDayByRoutineId, _coveredDayByRoutineId)&&(identical(other.lastDailyActionDay, lastDailyActionDay) || other.lastDailyActionDay == lastDailyActionDay)&&const DeepCollectionEquality().equals(other.usesByDailyActionId, _usesByDailyActionId)&&(identical(other.goalSavingsRupiah, goalSavingsRupiah) || other.goalSavingsRupiah == goalSavingsRupiah)&&(identical(other.reachedGoalCount, reachedGoalCount) || other.reachedGoalCount == reachedGoalCount)&&(identical(other.rngState, rngState) || other.rngState == rngState)&&(identical(other.betRngState, betRngState) || other.betRngState == betRngState)&&(identical(other.ending, ending) || other.ending == ending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,levelId,dayNumber,phase,stats,salaryRupiah,const DeepCollectionEquality().hash(_flags),debtLedger,const DeepCollectionEquality().hash(_investments),const DeepCollectionEquality().hash(_scheduledFollowUps),const DeepCollectionEquality().hash(_occurrencesByEventId),const DeepCollectionEquality().hash(_drawnTodayEventIds),const DeepCollectionEquality().hash(_pendingEventIds),const DeepCollectionEquality().hash(_routines),const DeepCollectionEquality().hash(_coveredDayByRoutineId),lastDailyActionDay,const DeepCollectionEquality().hash(_usesByDailyActionId),goalSavingsRupiah,reachedGoalCount,rngState,betRngState,ending]);
}

@override
String toString() {
    return 'GameState(levelId: $levelId, dayNumber: $dayNumber, phase: $phase, stats: $stats, salaryRupiah: $salaryRupiah, flags: $flags, debtLedger: $debtLedger, investments: $investments, scheduledFollowUps: $scheduledFollowUps, occurrencesByEventId: $occurrencesByEventId, drawnTodayEventIds: $drawnTodayEventIds, pendingEventIds: $pendingEventIds, routines: $routines, coveredDayByRoutineId: $coveredDayByRoutineId, lastDailyActionDay: $lastDailyActionDay, usesByDailyActionId: $usesByDailyActionId, goalSavingsRupiah: $goalSavingsRupiah, reachedGoalCount: $reachedGoalCount, rngState: $rngState, betRngState: $betRngState, ending: $ending)';
}


}

/// @nodoc
abstract mixin class _$GameStateCopyWith<$Res> implements $GameStateCopyWith<$Res> {
  factory _$GameStateCopyWith(_GameState value, $Res Function(_GameState) _then) = __$GameStateCopyWithImpl;
@override @useResult
$Res call({
 LevelId levelId, int dayNumber, DayPhase phase, PlayerStats stats, int salaryRupiah, List<String> flags, DebtLedger debtLedger, List<Investment> investments, List<ScheduledFollowUp> scheduledFollowUps, Map<String, int> occurrencesByEventId, List<EventId> drawnTodayEventIds, List<EventId> pendingEventIds, List<DailyRoutine> routines, Map<String, int> coveredDayByRoutineId, int lastDailyActionDay, Map<String, int> usesByDailyActionId, int goalSavingsRupiah, int reachedGoalCount, int rngState, int betRngState, EndingType? ending
});


@override $PlayerStatsCopyWith<$Res> get stats;@override $DebtLedgerCopyWith<$Res> get debtLedger;

}
/// @nodoc
class __$GameStateCopyWithImpl<$Res>
    implements _$GameStateCopyWith<$Res> {
  __$GameStateCopyWithImpl(this._self, this._then);

  final _GameState _self;
  final $Res Function(_GameState) _then;

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? levelId = null,Object? dayNumber = null,Object? phase = null,Object? stats = null,Object? salaryRupiah = null,Object? flags = null,Object? debtLedger = null,Object? investments = null,Object? scheduledFollowUps = null,Object? occurrencesByEventId = null,Object? drawnTodayEventIds = null,Object? pendingEventIds = null,Object? routines = null,Object? coveredDayByRoutineId = null,Object? lastDailyActionDay = null,Object? usesByDailyActionId = null,Object? goalSavingsRupiah = null,Object? reachedGoalCount = null,Object? rngState = null,Object? betRngState = null,Object? ending = freezed,}) {
  return _then(_GameState(
levelId: null == levelId ? _self.levelId : levelId // ignore: cast_nullable_to_non_nullable
as LevelId,dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as DayPhase,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as PlayerStats,salaryRupiah: null == salaryRupiah ? _self.salaryRupiah : salaryRupiah // ignore: cast_nullable_to_non_nullable
as int,flags: null == flags ? _self._flags : flags // ignore: cast_nullable_to_non_nullable
as List<String>,debtLedger: null == debtLedger ? _self.debtLedger : debtLedger // ignore: cast_nullable_to_non_nullable
as DebtLedger,investments: null == investments ? _self._investments : investments // ignore: cast_nullable_to_non_nullable
as List<Investment>,scheduledFollowUps: null == scheduledFollowUps ? _self._scheduledFollowUps : scheduledFollowUps // ignore: cast_nullable_to_non_nullable
as List<ScheduledFollowUp>,occurrencesByEventId: null == occurrencesByEventId ? _self._occurrencesByEventId : occurrencesByEventId // ignore: cast_nullable_to_non_nullable
as Map<String, int>,drawnTodayEventIds: null == drawnTodayEventIds ? _self._drawnTodayEventIds : drawnTodayEventIds // ignore: cast_nullable_to_non_nullable
as List<EventId>,pendingEventIds: null == pendingEventIds ? _self._pendingEventIds : pendingEventIds // ignore: cast_nullable_to_non_nullable
as List<EventId>,routines: null == routines ? _self._routines : routines // ignore: cast_nullable_to_non_nullable
as List<DailyRoutine>,coveredDayByRoutineId: null == coveredDayByRoutineId ? _self._coveredDayByRoutineId : coveredDayByRoutineId // ignore: cast_nullable_to_non_nullable
as Map<String, int>,lastDailyActionDay: null == lastDailyActionDay ? _self.lastDailyActionDay : lastDailyActionDay // ignore: cast_nullable_to_non_nullable
as int,usesByDailyActionId: null == usesByDailyActionId ? _self._usesByDailyActionId : usesByDailyActionId // ignore: cast_nullable_to_non_nullable
as Map<String, int>,goalSavingsRupiah: null == goalSavingsRupiah ? _self.goalSavingsRupiah : goalSavingsRupiah // ignore: cast_nullable_to_non_nullable
as int,reachedGoalCount: null == reachedGoalCount ? _self.reachedGoalCount : reachedGoalCount // ignore: cast_nullable_to_non_nullable
as int,rngState: null == rngState ? _self.rngState : rngState // ignore: cast_nullable_to_non_nullable
as int,betRngState: null == betRngState ? _self.betRngState : betRngState // ignore: cast_nullable_to_non_nullable
as int,ending: freezed == ending ? _self.ending : ending // ignore: cast_nullable_to_non_nullable
as EndingType?,
  ));
}

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlayerStatsCopyWith<$Res> get stats {
  
  return $PlayerStatsCopyWith<$Res>(_self.stats, (value) {
    return _then(_self.copyWith(stats: value));
  });
}/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DebtLedgerCopyWith<$Res> get debtLedger {
  
  return $DebtLedgerCopyWith<$Res>(_self.debtLedger, (value) {
    return _then(_self.copyWith(debtLedger: value));
  });
}
}

// dart format on
