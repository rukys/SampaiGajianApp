// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'daily_action.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DailyAction {

 DailyActionId get id; List<int> get levels; EventCategory get category; String get label; String get description; EventConditions get conditions; StatEffects get effects; String? get coversRoutineTomorrow; int? get saveToGoalRupiah; bool get repaysDebtEarly;
/// Create a copy of DailyAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyActionCopyWith<DailyAction> get copyWith => _$DailyActionCopyWithImpl<DailyAction>(this as DailyAction, _$identity);

  /// Serializes this DailyAction to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DailyAction;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyAction&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.levels, _this.levels)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.conditions, _this.conditions) || other.conditions == _this.conditions)&&(identical(other.effects, _this.effects) || other.effects == _this.effects)&&(identical(other.coversRoutineTomorrow, _this.coversRoutineTomorrow) || other.coversRoutineTomorrow == _this.coversRoutineTomorrow)&&(identical(other.saveToGoalRupiah, _this.saveToGoalRupiah) || other.saveToGoalRupiah == _this.saveToGoalRupiah)&&(identical(other.repaysDebtEarly, _this.repaysDebtEarly) || other.repaysDebtEarly == _this.repaysDebtEarly));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DailyAction;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.levels),_this.category,_this.label,_this.description,_this.conditions,_this.effects,_this.coversRoutineTomorrow,_this.saveToGoalRupiah,_this.repaysDebtEarly);
}

@override
String toString() {
  final _this = this as DailyAction;
  return 'DailyAction(id: ${_this.id}, levels: ${_this.levels}, category: ${_this.category}, label: ${_this.label}, description: ${_this.description}, conditions: ${_this.conditions}, effects: ${_this.effects}, coversRoutineTomorrow: ${_this.coversRoutineTomorrow}, saveToGoalRupiah: ${_this.saveToGoalRupiah}, repaysDebtEarly: ${_this.repaysDebtEarly})';
}


}

/// @nodoc
abstract mixin class $DailyActionCopyWith<$Res>  {
  factory $DailyActionCopyWith(DailyAction value, $Res Function(DailyAction) _then) = _$DailyActionCopyWithImpl;
@useResult
$Res call({
 DailyActionId id, List<int> levels, EventCategory category, String label, String description, EventConditions conditions, StatEffects effects, String? coversRoutineTomorrow, int? saveToGoalRupiah, bool repaysDebtEarly
});


$EventConditionsCopyWith<$Res> get conditions;$StatEffectsCopyWith<$Res> get effects;

}
/// @nodoc
class _$DailyActionCopyWithImpl<$Res>
    implements $DailyActionCopyWith<$Res> {
  _$DailyActionCopyWithImpl(this._self, this._then);

  final DailyAction _self;
  final $Res Function(DailyAction) _then;

/// Create a copy of DailyAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? levels = null,Object? category = null,Object? label = null,Object? description = null,Object? conditions = null,Object? effects = null,Object? coversRoutineTomorrow = freezed,Object? saveToGoalRupiah = freezed,Object? repaysDebtEarly = null,}) {
  return _then(DailyAction(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as DailyActionId,levels: null == levels ? _self.levels : levels // ignore: cast_nullable_to_non_nullable
as List<int>,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as EventCategory,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,conditions: null == conditions ? _self.conditions : conditions // ignore: cast_nullable_to_non_nullable
as EventConditions,effects: null == effects ? _self.effects : effects // ignore: cast_nullable_to_non_nullable
as StatEffects,coversRoutineTomorrow: freezed == coversRoutineTomorrow ? _self.coversRoutineTomorrow : coversRoutineTomorrow // ignore: cast_nullable_to_non_nullable
as String?,saveToGoalRupiah: freezed == saveToGoalRupiah ? _self.saveToGoalRupiah : saveToGoalRupiah // ignore: cast_nullable_to_non_nullable
as int?,repaysDebtEarly: null == repaysDebtEarly ? _self.repaysDebtEarly : repaysDebtEarly // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of DailyAction
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventConditionsCopyWith<$Res> get conditions {
  
  return $EventConditionsCopyWith<$Res>(_self.conditions, (value) {
    return _then(_self.copyWith(conditions: value));
  });
}/// Create a copy of DailyAction
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatEffectsCopyWith<$Res> get effects {
  
  return $StatEffectsCopyWith<$Res>(_self.effects, (value) {
    return _then(_self.copyWith(effects: value));
  });
}
}


/// Adds pattern-matching-related methods to [DailyAction].
extension DailyActionPatterns on DailyAction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyAction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyAction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyAction value)  $default,){
final _that = this;
switch (_that) {
case _DailyAction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyAction value)?  $default,){
final _that = this;
switch (_that) {
case _DailyAction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DailyActionId id,  List<int> levels,  EventCategory category,  String label,  String description,  EventConditions conditions,  StatEffects effects,  String? coversRoutineTomorrow,  int? saveToGoalRupiah,  bool repaysDebtEarly)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyAction() when $default != null:
return $default(_that.id,_that.levels,_that.category,_that.label,_that.description,_that.conditions,_that.effects,_that.coversRoutineTomorrow,_that.saveToGoalRupiah,_that.repaysDebtEarly);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DailyActionId id,  List<int> levels,  EventCategory category,  String label,  String description,  EventConditions conditions,  StatEffects effects,  String? coversRoutineTomorrow,  int? saveToGoalRupiah,  bool repaysDebtEarly)  $default,) {final _that = this;
switch (_that) {
case _DailyAction():
return $default(_that.id,_that.levels,_that.category,_that.label,_that.description,_that.conditions,_that.effects,_that.coversRoutineTomorrow,_that.saveToGoalRupiah,_that.repaysDebtEarly);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DailyActionId id,  List<int> levels,  EventCategory category,  String label,  String description,  EventConditions conditions,  StatEffects effects,  String? coversRoutineTomorrow,  int? saveToGoalRupiah,  bool repaysDebtEarly)?  $default,) {final _that = this;
switch (_that) {
case _DailyAction() when $default != null:
return $default(_that.id,_that.levels,_that.category,_that.label,_that.description,_that.conditions,_that.effects,_that.coversRoutineTomorrow,_that.saveToGoalRupiah,_that.repaysDebtEarly);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DailyAction implements DailyAction {
  const _DailyAction({required this.id, required  List<int> levels, required this.category, required this.label, required this.description, this.conditions = const EventConditions(), this.effects = const StatEffects(), this.coversRoutineTomorrow, this.saveToGoalRupiah, this.repaysDebtEarly = false}): _levels = levels;
  factory _DailyAction.fromJson(Map<String, dynamic> json) => _$DailyActionFromJson(json);

@override final  DailyActionId id;
 final  List<int> _levels;
@override List<int> get levels {
  if (_levels is EqualUnmodifiableListView) return _levels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_levels);
}

@override final  EventCategory category;
@override final  String label;
@override final  String description;
@override@JsonKey() final  EventConditions conditions;
@override@JsonKey() final  StatEffects effects;
@override final  String? coversRoutineTomorrow;
@override final  int? saveToGoalRupiah;
@override@JsonKey() final  bool repaysDebtEarly;

/// Create a copy of DailyAction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyActionCopyWith<_DailyAction> get copyWith => __$DailyActionCopyWithImpl<_DailyAction>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DailyActionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyAction&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.levels, _levels)&&(identical(other.category, category) || other.category == category)&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.conditions, conditions) || other.conditions == conditions)&&(identical(other.effects, effects) || other.effects == effects)&&(identical(other.coversRoutineTomorrow, coversRoutineTomorrow) || other.coversRoutineTomorrow == coversRoutineTomorrow)&&(identical(other.saveToGoalRupiah, saveToGoalRupiah) || other.saveToGoalRupiah == saveToGoalRupiah)&&(identical(other.repaysDebtEarly, repaysDebtEarly) || other.repaysDebtEarly == repaysDebtEarly));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_levels),category,label,description,conditions,effects,coversRoutineTomorrow,saveToGoalRupiah,repaysDebtEarly);
}

@override
String toString() {
    return 'DailyAction(id: $id, levels: $levels, category: $category, label: $label, description: $description, conditions: $conditions, effects: $effects, coversRoutineTomorrow: $coversRoutineTomorrow, saveToGoalRupiah: $saveToGoalRupiah, repaysDebtEarly: $repaysDebtEarly)';
}


}

/// @nodoc
abstract mixin class _$DailyActionCopyWith<$Res> implements $DailyActionCopyWith<$Res> {
  factory _$DailyActionCopyWith(_DailyAction value, $Res Function(_DailyAction) _then) = __$DailyActionCopyWithImpl;
@override @useResult
$Res call({
 DailyActionId id, List<int> levels, EventCategory category, String label, String description, EventConditions conditions, StatEffects effects, String? coversRoutineTomorrow, int? saveToGoalRupiah, bool repaysDebtEarly
});


@override $EventConditionsCopyWith<$Res> get conditions;@override $StatEffectsCopyWith<$Res> get effects;

}
/// @nodoc
class __$DailyActionCopyWithImpl<$Res>
    implements _$DailyActionCopyWith<$Res> {
  __$DailyActionCopyWithImpl(this._self, this._then);

  final _DailyAction _self;
  final $Res Function(_DailyAction) _then;

/// Create a copy of DailyAction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? levels = null,Object? category = null,Object? label = null,Object? description = null,Object? conditions = null,Object? effects = null,Object? coversRoutineTomorrow = freezed,Object? saveToGoalRupiah = freezed,Object? repaysDebtEarly = null,}) {
  return _then(_DailyAction(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as DailyActionId,levels: null == levels ? _self._levels : levels // ignore: cast_nullable_to_non_nullable
as List<int>,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as EventCategory,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,conditions: null == conditions ? _self.conditions : conditions // ignore: cast_nullable_to_non_nullable
as EventConditions,effects: null == effects ? _self.effects : effects // ignore: cast_nullable_to_non_nullable
as StatEffects,coversRoutineTomorrow: freezed == coversRoutineTomorrow ? _self.coversRoutineTomorrow : coversRoutineTomorrow // ignore: cast_nullable_to_non_nullable
as String?,saveToGoalRupiah: freezed == saveToGoalRupiah ? _self.saveToGoalRupiah : saveToGoalRupiah // ignore: cast_nullable_to_non_nullable
as int?,repaysDebtEarly: null == repaysDebtEarly ? _self.repaysDebtEarly : repaysDebtEarly // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of DailyAction
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventConditionsCopyWith<$Res> get conditions {
  
  return $EventConditionsCopyWith<$Res>(_self.conditions, (value) {
    return _then(_self.copyWith(conditions: value));
  });
}/// Create a copy of DailyAction
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatEffectsCopyWith<$Res> get effects {
  
  return $StatEffectsCopyWith<$Res>(_self.effects, (value) {
    return _then(_self.copyWith(effects: value));
  });
}
}

// dart format on
