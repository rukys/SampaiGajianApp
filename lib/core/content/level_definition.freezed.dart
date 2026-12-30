// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'level_definition.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LevelDefinition {

 LevelId get id; int get number; String get characterName; String? get characterSummary; String? get portrait; CharacterExpressions? get expressions; LevelId? get unlockAfterLevelId; int get daysPerRun; int? get salaryRupiah; SourceId? get salarySourceId; List<FixedExpense> get fixedExpenses; StartingStats get startingStats; List<String> get startingFlags; List<DailyRoutine> get startingRoutines; List<ScheduledEvent> get scheduledEvents; DayPlan get dayPlan; EventId? get exhaustedEventId; String? get tuningNotes;
/// Create a copy of LevelDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LevelDefinitionCopyWith<LevelDefinition> get copyWith => _$LevelDefinitionCopyWithImpl<LevelDefinition>(this as LevelDefinition, _$identity);

  /// Serializes this LevelDefinition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LevelDefinition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LevelDefinition&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.number, _this.number) || other.number == _this.number)&&(identical(other.characterName, _this.characterName) || other.characterName == _this.characterName)&&(identical(other.characterSummary, _this.characterSummary) || other.characterSummary == _this.characterSummary)&&(identical(other.portrait, _this.portrait) || other.portrait == _this.portrait)&&(identical(other.expressions, _this.expressions) || other.expressions == _this.expressions)&&(identical(other.unlockAfterLevelId, _this.unlockAfterLevelId) || other.unlockAfterLevelId == _this.unlockAfterLevelId)&&(identical(other.daysPerRun, _this.daysPerRun) || other.daysPerRun == _this.daysPerRun)&&(identical(other.salaryRupiah, _this.salaryRupiah) || other.salaryRupiah == _this.salaryRupiah)&&(identical(other.salarySourceId, _this.salarySourceId) || other.salarySourceId == _this.salarySourceId)&&const DeepCollectionEquality().equals(other.fixedExpenses, _this.fixedExpenses)&&(identical(other.startingStats, _this.startingStats) || other.startingStats == _this.startingStats)&&const DeepCollectionEquality().equals(other.startingFlags, _this.startingFlags)&&const DeepCollectionEquality().equals(other.startingRoutines, _this.startingRoutines)&&const DeepCollectionEquality().equals(other.scheduledEvents, _this.scheduledEvents)&&(identical(other.dayPlan, _this.dayPlan) || other.dayPlan == _this.dayPlan)&&(identical(other.exhaustedEventId, _this.exhaustedEventId) || other.exhaustedEventId == _this.exhaustedEventId)&&(identical(other.tuningNotes, _this.tuningNotes) || other.tuningNotes == _this.tuningNotes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LevelDefinition;
  return Object.hash(runtimeType,_this.id,_this.number,_this.characterName,_this.characterSummary,_this.portrait,_this.expressions,_this.unlockAfterLevelId,_this.daysPerRun,_this.salaryRupiah,_this.salarySourceId,const DeepCollectionEquality().hash(_this.fixedExpenses),_this.startingStats,const DeepCollectionEquality().hash(_this.startingFlags),const DeepCollectionEquality().hash(_this.startingRoutines),const DeepCollectionEquality().hash(_this.scheduledEvents),_this.dayPlan,_this.exhaustedEventId,_this.tuningNotes);
}

@override
String toString() {
  final _this = this as LevelDefinition;
  return 'LevelDefinition(id: ${_this.id}, number: ${_this.number}, characterName: ${_this.characterName}, characterSummary: ${_this.characterSummary}, portrait: ${_this.portrait}, expressions: ${_this.expressions}, unlockAfterLevelId: ${_this.unlockAfterLevelId}, daysPerRun: ${_this.daysPerRun}, salaryRupiah: ${_this.salaryRupiah}, salarySourceId: ${_this.salarySourceId}, fixedExpenses: ${_this.fixedExpenses}, startingStats: ${_this.startingStats}, startingFlags: ${_this.startingFlags}, startingRoutines: ${_this.startingRoutines}, scheduledEvents: ${_this.scheduledEvents}, dayPlan: ${_this.dayPlan}, exhaustedEventId: ${_this.exhaustedEventId}, tuningNotes: ${_this.tuningNotes})';
}


}

/// @nodoc
abstract mixin class $LevelDefinitionCopyWith<$Res>  {
  factory $LevelDefinitionCopyWith(LevelDefinition value, $Res Function(LevelDefinition) _then) = _$LevelDefinitionCopyWithImpl;
@useResult
$Res call({
 LevelId id, int number, String characterName, String? characterSummary, String? portrait, CharacterExpressions? expressions, LevelId? unlockAfterLevelId, int daysPerRun, int? salaryRupiah, SourceId? salarySourceId, List<FixedExpense> fixedExpenses, StartingStats startingStats, List<String> startingFlags, List<DailyRoutine> startingRoutines, List<ScheduledEvent> scheduledEvents, DayPlan dayPlan, EventId? exhaustedEventId, String? tuningNotes
});


$CharacterExpressionsCopyWith<$Res>? get expressions;$StartingStatsCopyWith<$Res> get startingStats;$DayPlanCopyWith<$Res> get dayPlan;

}
/// @nodoc
class _$LevelDefinitionCopyWithImpl<$Res>
    implements $LevelDefinitionCopyWith<$Res> {
  _$LevelDefinitionCopyWithImpl(this._self, this._then);

  final LevelDefinition _self;
  final $Res Function(LevelDefinition) _then;

/// Create a copy of LevelDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? number = null,Object? characterName = null,Object? characterSummary = freezed,Object? portrait = freezed,Object? expressions = freezed,Object? unlockAfterLevelId = freezed,Object? daysPerRun = null,Object? salaryRupiah = freezed,Object? salarySourceId = freezed,Object? fixedExpenses = null,Object? startingStats = null,Object? startingFlags = null,Object? startingRoutines = null,Object? scheduledEvents = null,Object? dayPlan = null,Object? exhaustedEventId = freezed,Object? tuningNotes = freezed,}) {
  return _then(LevelDefinition(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as LevelId,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,characterName: null == characterName ? _self.characterName : characterName // ignore: cast_nullable_to_non_nullable
as String,characterSummary: freezed == characterSummary ? _self.characterSummary : characterSummary // ignore: cast_nullable_to_non_nullable
as String?,portrait: freezed == portrait ? _self.portrait : portrait // ignore: cast_nullable_to_non_nullable
as String?,expressions: freezed == expressions ? _self.expressions : expressions // ignore: cast_nullable_to_non_nullable
as CharacterExpressions?,unlockAfterLevelId: freezed == unlockAfterLevelId ? _self.unlockAfterLevelId : unlockAfterLevelId // ignore: cast_nullable_to_non_nullable
as LevelId?,daysPerRun: null == daysPerRun ? _self.daysPerRun : daysPerRun // ignore: cast_nullable_to_non_nullable
as int,salaryRupiah: freezed == salaryRupiah ? _self.salaryRupiah : salaryRupiah // ignore: cast_nullable_to_non_nullable
as int?,salarySourceId: freezed == salarySourceId ? _self.salarySourceId : salarySourceId // ignore: cast_nullable_to_non_nullable
as SourceId?,fixedExpenses: null == fixedExpenses ? _self.fixedExpenses : fixedExpenses // ignore: cast_nullable_to_non_nullable
as List<FixedExpense>,startingStats: null == startingStats ? _self.startingStats : startingStats // ignore: cast_nullable_to_non_nullable
as StartingStats,startingFlags: null == startingFlags ? _self.startingFlags : startingFlags // ignore: cast_nullable_to_non_nullable
as List<String>,startingRoutines: null == startingRoutines ? _self.startingRoutines : startingRoutines // ignore: cast_nullable_to_non_nullable
as List<DailyRoutine>,scheduledEvents: null == scheduledEvents ? _self.scheduledEvents : scheduledEvents // ignore: cast_nullable_to_non_nullable
as List<ScheduledEvent>,dayPlan: null == dayPlan ? _self.dayPlan : dayPlan // ignore: cast_nullable_to_non_nullable
as DayPlan,exhaustedEventId: freezed == exhaustedEventId ? _self.exhaustedEventId : exhaustedEventId // ignore: cast_nullable_to_non_nullable
as EventId?,tuningNotes: freezed == tuningNotes ? _self.tuningNotes : tuningNotes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of LevelDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterExpressionsCopyWith<$Res>? get expressions {
    if (_self.expressions == null) {
    return null;
  }

  return $CharacterExpressionsCopyWith<$Res>(_self.expressions!, (value) {
    return _then(_self.copyWith(expressions: value));
  });
}/// Create a copy of LevelDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StartingStatsCopyWith<$Res> get startingStats {
  
  return $StartingStatsCopyWith<$Res>(_self.startingStats, (value) {
    return _then(_self.copyWith(startingStats: value));
  });
}/// Create a copy of LevelDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DayPlanCopyWith<$Res> get dayPlan {
  
  return $DayPlanCopyWith<$Res>(_self.dayPlan, (value) {
    return _then(_self.copyWith(dayPlan: value));
  });
}
}


/// Adds pattern-matching-related methods to [LevelDefinition].
extension LevelDefinitionPatterns on LevelDefinition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LevelDefinition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LevelDefinition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LevelDefinition value)  $default,){
final _that = this;
switch (_that) {
case _LevelDefinition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LevelDefinition value)?  $default,){
final _that = this;
switch (_that) {
case _LevelDefinition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LevelId id,  int number,  String characterName,  String? characterSummary,  String? portrait,  CharacterExpressions? expressions,  LevelId? unlockAfterLevelId,  int daysPerRun,  int? salaryRupiah,  SourceId? salarySourceId,  List<FixedExpense> fixedExpenses,  StartingStats startingStats,  List<String> startingFlags,  List<DailyRoutine> startingRoutines,  List<ScheduledEvent> scheduledEvents,  DayPlan dayPlan,  EventId? exhaustedEventId,  String? tuningNotes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LevelDefinition() when $default != null:
return $default(_that.id,_that.number,_that.characterName,_that.characterSummary,_that.portrait,_that.expressions,_that.unlockAfterLevelId,_that.daysPerRun,_that.salaryRupiah,_that.salarySourceId,_that.fixedExpenses,_that.startingStats,_that.startingFlags,_that.startingRoutines,_that.scheduledEvents,_that.dayPlan,_that.exhaustedEventId,_that.tuningNotes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LevelId id,  int number,  String characterName,  String? characterSummary,  String? portrait,  CharacterExpressions? expressions,  LevelId? unlockAfterLevelId,  int daysPerRun,  int? salaryRupiah,  SourceId? salarySourceId,  List<FixedExpense> fixedExpenses,  StartingStats startingStats,  List<String> startingFlags,  List<DailyRoutine> startingRoutines,  List<ScheduledEvent> scheduledEvents,  DayPlan dayPlan,  EventId? exhaustedEventId,  String? tuningNotes)  $default,) {final _that = this;
switch (_that) {
case _LevelDefinition():
return $default(_that.id,_that.number,_that.characterName,_that.characterSummary,_that.portrait,_that.expressions,_that.unlockAfterLevelId,_that.daysPerRun,_that.salaryRupiah,_that.salarySourceId,_that.fixedExpenses,_that.startingStats,_that.startingFlags,_that.startingRoutines,_that.scheduledEvents,_that.dayPlan,_that.exhaustedEventId,_that.tuningNotes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LevelId id,  int number,  String characterName,  String? characterSummary,  String? portrait,  CharacterExpressions? expressions,  LevelId? unlockAfterLevelId,  int daysPerRun,  int? salaryRupiah,  SourceId? salarySourceId,  List<FixedExpense> fixedExpenses,  StartingStats startingStats,  List<String> startingFlags,  List<DailyRoutine> startingRoutines,  List<ScheduledEvent> scheduledEvents,  DayPlan dayPlan,  EventId? exhaustedEventId,  String? tuningNotes)?  $default,) {final _that = this;
switch (_that) {
case _LevelDefinition() when $default != null:
return $default(_that.id,_that.number,_that.characterName,_that.characterSummary,_that.portrait,_that.expressions,_that.unlockAfterLevelId,_that.daysPerRun,_that.salaryRupiah,_that.salarySourceId,_that.fixedExpenses,_that.startingStats,_that.startingFlags,_that.startingRoutines,_that.scheduledEvents,_that.dayPlan,_that.exhaustedEventId,_that.tuningNotes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LevelDefinition implements LevelDefinition {
  const _LevelDefinition({required this.id, required this.number, required this.characterName, this.characterSummary, this.portrait, this.expressions, this.unlockAfterLevelId, required this.daysPerRun, required this.salaryRupiah, this.salarySourceId,  List<FixedExpense> fixedExpenses = const <FixedExpense>[], required this.startingStats,  List<String> startingFlags = const <String>[],  List<DailyRoutine> startingRoutines = const <DailyRoutine>[],  List<ScheduledEvent> scheduledEvents = const <ScheduledEvent>[], required this.dayPlan, this.exhaustedEventId, this.tuningNotes}): _fixedExpenses = fixedExpenses,_startingFlags = startingFlags,_startingRoutines = startingRoutines,_scheduledEvents = scheduledEvents;
  factory _LevelDefinition.fromJson(Map<String, dynamic> json) => _$LevelDefinitionFromJson(json);

@override final  LevelId id;
@override final  int number;
@override final  String characterName;
@override final  String? characterSummary;
@override final  String? portrait;
@override final  CharacterExpressions? expressions;
@override final  LevelId? unlockAfterLevelId;
@override final  int daysPerRun;
@override final  int? salaryRupiah;
@override final  SourceId? salarySourceId;
 final  List<FixedExpense> _fixedExpenses;
@override@JsonKey() List<FixedExpense> get fixedExpenses {
  if (_fixedExpenses is EqualUnmodifiableListView) return _fixedExpenses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fixedExpenses);
}

@override final  StartingStats startingStats;
 final  List<String> _startingFlags;
@override@JsonKey() List<String> get startingFlags {
  if (_startingFlags is EqualUnmodifiableListView) return _startingFlags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_startingFlags);
}

 final  List<DailyRoutine> _startingRoutines;
@override@JsonKey() List<DailyRoutine> get startingRoutines {
  if (_startingRoutines is EqualUnmodifiableListView) return _startingRoutines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_startingRoutines);
}

 final  List<ScheduledEvent> _scheduledEvents;
@override@JsonKey() List<ScheduledEvent> get scheduledEvents {
  if (_scheduledEvents is EqualUnmodifiableListView) return _scheduledEvents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scheduledEvents);
}

@override final  DayPlan dayPlan;
@override final  EventId? exhaustedEventId;
@override final  String? tuningNotes;

/// Create a copy of LevelDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LevelDefinitionCopyWith<_LevelDefinition> get copyWith => __$LevelDefinitionCopyWithImpl<_LevelDefinition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LevelDefinitionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LevelDefinition&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.characterName, characterName) || other.characterName == characterName)&&(identical(other.characterSummary, characterSummary) || other.characterSummary == characterSummary)&&(identical(other.portrait, portrait) || other.portrait == portrait)&&(identical(other.expressions, expressions) || other.expressions == expressions)&&(identical(other.unlockAfterLevelId, unlockAfterLevelId) || other.unlockAfterLevelId == unlockAfterLevelId)&&(identical(other.daysPerRun, daysPerRun) || other.daysPerRun == daysPerRun)&&(identical(other.salaryRupiah, salaryRupiah) || other.salaryRupiah == salaryRupiah)&&(identical(other.salarySourceId, salarySourceId) || other.salarySourceId == salarySourceId)&&const DeepCollectionEquality().equals(other.fixedExpenses, _fixedExpenses)&&(identical(other.startingStats, startingStats) || other.startingStats == startingStats)&&const DeepCollectionEquality().equals(other.startingFlags, _startingFlags)&&const DeepCollectionEquality().equals(other.startingRoutines, _startingRoutines)&&const DeepCollectionEquality().equals(other.scheduledEvents, _scheduledEvents)&&(identical(other.dayPlan, dayPlan) || other.dayPlan == dayPlan)&&(identical(other.exhaustedEventId, exhaustedEventId) || other.exhaustedEventId == exhaustedEventId)&&(identical(other.tuningNotes, tuningNotes) || other.tuningNotes == tuningNotes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,number,characterName,characterSummary,portrait,expressions,unlockAfterLevelId,daysPerRun,salaryRupiah,salarySourceId,const DeepCollectionEquality().hash(_fixedExpenses),startingStats,const DeepCollectionEquality().hash(_startingFlags),const DeepCollectionEquality().hash(_startingRoutines),const DeepCollectionEquality().hash(_scheduledEvents),dayPlan,exhaustedEventId,tuningNotes);
}

@override
String toString() {
    return 'LevelDefinition(id: $id, number: $number, characterName: $characterName, characterSummary: $characterSummary, portrait: $portrait, expressions: $expressions, unlockAfterLevelId: $unlockAfterLevelId, daysPerRun: $daysPerRun, salaryRupiah: $salaryRupiah, salarySourceId: $salarySourceId, fixedExpenses: $fixedExpenses, startingStats: $startingStats, startingFlags: $startingFlags, startingRoutines: $startingRoutines, scheduledEvents: $scheduledEvents, dayPlan: $dayPlan, exhaustedEventId: $exhaustedEventId, tuningNotes: $tuningNotes)';
}


}

/// @nodoc
abstract mixin class _$LevelDefinitionCopyWith<$Res> implements $LevelDefinitionCopyWith<$Res> {
  factory _$LevelDefinitionCopyWith(_LevelDefinition value, $Res Function(_LevelDefinition) _then) = __$LevelDefinitionCopyWithImpl;
@override @useResult
$Res call({
 LevelId id, int number, String characterName, String? characterSummary, String? portrait, CharacterExpressions? expressions, LevelId? unlockAfterLevelId, int daysPerRun, int? salaryRupiah, SourceId? salarySourceId, List<FixedExpense> fixedExpenses, StartingStats startingStats, List<String> startingFlags, List<DailyRoutine> startingRoutines, List<ScheduledEvent> scheduledEvents, DayPlan dayPlan, EventId? exhaustedEventId, String? tuningNotes
});


@override $CharacterExpressionsCopyWith<$Res>? get expressions;@override $StartingStatsCopyWith<$Res> get startingStats;@override $DayPlanCopyWith<$Res> get dayPlan;

}
/// @nodoc
class __$LevelDefinitionCopyWithImpl<$Res>
    implements _$LevelDefinitionCopyWith<$Res> {
  __$LevelDefinitionCopyWithImpl(this._self, this._then);

  final _LevelDefinition _self;
  final $Res Function(_LevelDefinition) _then;

/// Create a copy of LevelDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? number = null,Object? characterName = null,Object? characterSummary = freezed,Object? portrait = freezed,Object? expressions = freezed,Object? unlockAfterLevelId = freezed,Object? daysPerRun = null,Object? salaryRupiah = freezed,Object? salarySourceId = freezed,Object? fixedExpenses = null,Object? startingStats = null,Object? startingFlags = null,Object? startingRoutines = null,Object? scheduledEvents = null,Object? dayPlan = null,Object? exhaustedEventId = freezed,Object? tuningNotes = freezed,}) {
  return _then(_LevelDefinition(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as LevelId,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,characterName: null == characterName ? _self.characterName : characterName // ignore: cast_nullable_to_non_nullable
as String,characterSummary: freezed == characterSummary ? _self.characterSummary : characterSummary // ignore: cast_nullable_to_non_nullable
as String?,portrait: freezed == portrait ? _self.portrait : portrait // ignore: cast_nullable_to_non_nullable
as String?,expressions: freezed == expressions ? _self.expressions : expressions // ignore: cast_nullable_to_non_nullable
as CharacterExpressions?,unlockAfterLevelId: freezed == unlockAfterLevelId ? _self.unlockAfterLevelId : unlockAfterLevelId // ignore: cast_nullable_to_non_nullable
as LevelId?,daysPerRun: null == daysPerRun ? _self.daysPerRun : daysPerRun // ignore: cast_nullable_to_non_nullable
as int,salaryRupiah: freezed == salaryRupiah ? _self.salaryRupiah : salaryRupiah // ignore: cast_nullable_to_non_nullable
as int?,salarySourceId: freezed == salarySourceId ? _self.salarySourceId : salarySourceId // ignore: cast_nullable_to_non_nullable
as SourceId?,fixedExpenses: null == fixedExpenses ? _self._fixedExpenses : fixedExpenses // ignore: cast_nullable_to_non_nullable
as List<FixedExpense>,startingStats: null == startingStats ? _self.startingStats : startingStats // ignore: cast_nullable_to_non_nullable
as StartingStats,startingFlags: null == startingFlags ? _self._startingFlags : startingFlags // ignore: cast_nullable_to_non_nullable
as List<String>,startingRoutines: null == startingRoutines ? _self._startingRoutines : startingRoutines // ignore: cast_nullable_to_non_nullable
as List<DailyRoutine>,scheduledEvents: null == scheduledEvents ? _self._scheduledEvents : scheduledEvents // ignore: cast_nullable_to_non_nullable
as List<ScheduledEvent>,dayPlan: null == dayPlan ? _self.dayPlan : dayPlan // ignore: cast_nullable_to_non_nullable
as DayPlan,exhaustedEventId: freezed == exhaustedEventId ? _self.exhaustedEventId : exhaustedEventId // ignore: cast_nullable_to_non_nullable
as EventId?,tuningNotes: freezed == tuningNotes ? _self.tuningNotes : tuningNotes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of LevelDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterExpressionsCopyWith<$Res>? get expressions {
    if (_self.expressions == null) {
    return null;
  }

  return $CharacterExpressionsCopyWith<$Res>(_self.expressions!, (value) {
    return _then(_self.copyWith(expressions: value));
  });
}/// Create a copy of LevelDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StartingStatsCopyWith<$Res> get startingStats {
  
  return $StartingStatsCopyWith<$Res>(_self.startingStats, (value) {
    return _then(_self.copyWith(startingStats: value));
  });
}/// Create a copy of LevelDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DayPlanCopyWith<$Res> get dayPlan {
  
  return $DayPlanCopyWith<$Res>(_self.dayPlan, (value) {
    return _then(_self.copyWith(dayPlan: value));
  });
}
}

// dart format on
