// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'daily_routine.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DailyRoutine {

 String get id; EventCategory get category; String get label; StatEffects get effects; StatEffects get effectsWhenBroke;
/// Create a copy of DailyRoutine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyRoutineCopyWith<DailyRoutine> get copyWith => _$DailyRoutineCopyWithImpl<DailyRoutine>(this as DailyRoutine, _$identity);

  /// Serializes this DailyRoutine to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DailyRoutine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyRoutine&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.effects, _this.effects) || other.effects == _this.effects)&&(identical(other.effectsWhenBroke, _this.effectsWhenBroke) || other.effectsWhenBroke == _this.effectsWhenBroke));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DailyRoutine;
  return Object.hash(runtimeType,_this.id,_this.category,_this.label,_this.effects,_this.effectsWhenBroke);
}

@override
String toString() {
  final _this = this as DailyRoutine;
  return 'DailyRoutine(id: ${_this.id}, category: ${_this.category}, label: ${_this.label}, effects: ${_this.effects}, effectsWhenBroke: ${_this.effectsWhenBroke})';
}


}

/// @nodoc
abstract mixin class $DailyRoutineCopyWith<$Res>  {
  factory $DailyRoutineCopyWith(DailyRoutine value, $Res Function(DailyRoutine) _then) = _$DailyRoutineCopyWithImpl;
@useResult
$Res call({
 String id, EventCategory category, String label, StatEffects effects, StatEffects effectsWhenBroke
});


$StatEffectsCopyWith<$Res> get effects;$StatEffectsCopyWith<$Res> get effectsWhenBroke;

}
/// @nodoc
class _$DailyRoutineCopyWithImpl<$Res>
    implements $DailyRoutineCopyWith<$Res> {
  _$DailyRoutineCopyWithImpl(this._self, this._then);

  final DailyRoutine _self;
  final $Res Function(DailyRoutine) _then;

/// Create a copy of DailyRoutine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? category = null,Object? label = null,Object? effects = null,Object? effectsWhenBroke = null,}) {
  return _then(DailyRoutine(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as EventCategory,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,effects: null == effects ? _self.effects : effects // ignore: cast_nullable_to_non_nullable
as StatEffects,effectsWhenBroke: null == effectsWhenBroke ? _self.effectsWhenBroke : effectsWhenBroke // ignore: cast_nullable_to_non_nullable
as StatEffects,
  ));
}
/// Create a copy of DailyRoutine
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatEffectsCopyWith<$Res> get effects {
  
  return $StatEffectsCopyWith<$Res>(_self.effects, (value) {
    return _then(_self.copyWith(effects: value));
  });
}/// Create a copy of DailyRoutine
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatEffectsCopyWith<$Res> get effectsWhenBroke {
  
  return $StatEffectsCopyWith<$Res>(_self.effectsWhenBroke, (value) {
    return _then(_self.copyWith(effectsWhenBroke: value));
  });
}
}


/// Adds pattern-matching-related methods to [DailyRoutine].
extension DailyRoutinePatterns on DailyRoutine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyRoutine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyRoutine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyRoutine value)  $default,){
final _that = this;
switch (_that) {
case _DailyRoutine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyRoutine value)?  $default,){
final _that = this;
switch (_that) {
case _DailyRoutine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  EventCategory category,  String label,  StatEffects effects,  StatEffects effectsWhenBroke)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyRoutine() when $default != null:
return $default(_that.id,_that.category,_that.label,_that.effects,_that.effectsWhenBroke);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  EventCategory category,  String label,  StatEffects effects,  StatEffects effectsWhenBroke)  $default,) {final _that = this;
switch (_that) {
case _DailyRoutine():
return $default(_that.id,_that.category,_that.label,_that.effects,_that.effectsWhenBroke);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  EventCategory category,  String label,  StatEffects effects,  StatEffects effectsWhenBroke)?  $default,) {final _that = this;
switch (_that) {
case _DailyRoutine() when $default != null:
return $default(_that.id,_that.category,_that.label,_that.effects,_that.effectsWhenBroke);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DailyRoutine implements DailyRoutine {
  const _DailyRoutine({required this.id, required this.category, required this.label, this.effects = const StatEffects(), this.effectsWhenBroke = const StatEffects()});
  factory _DailyRoutine.fromJson(Map<String, dynamic> json) => _$DailyRoutineFromJson(json);

@override final  String id;
@override final  EventCategory category;
@override final  String label;
@override@JsonKey() final  StatEffects effects;
@override@JsonKey() final  StatEffects effectsWhenBroke;

/// Create a copy of DailyRoutine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyRoutineCopyWith<_DailyRoutine> get copyWith => __$DailyRoutineCopyWithImpl<_DailyRoutine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DailyRoutineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyRoutine&&(identical(other.id, id) || other.id == id)&&(identical(other.category, category) || other.category == category)&&(identical(other.label, label) || other.label == label)&&(identical(other.effects, effects) || other.effects == effects)&&(identical(other.effectsWhenBroke, effectsWhenBroke) || other.effectsWhenBroke == effectsWhenBroke));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,category,label,effects,effectsWhenBroke);
}

@override
String toString() {
    return 'DailyRoutine(id: $id, category: $category, label: $label, effects: $effects, effectsWhenBroke: $effectsWhenBroke)';
}


}

/// @nodoc
abstract mixin class _$DailyRoutineCopyWith<$Res> implements $DailyRoutineCopyWith<$Res> {
  factory _$DailyRoutineCopyWith(_DailyRoutine value, $Res Function(_DailyRoutine) _then) = __$DailyRoutineCopyWithImpl;
@override @useResult
$Res call({
 String id, EventCategory category, String label, StatEffects effects, StatEffects effectsWhenBroke
});


@override $StatEffectsCopyWith<$Res> get effects;@override $StatEffectsCopyWith<$Res> get effectsWhenBroke;

}
/// @nodoc
class __$DailyRoutineCopyWithImpl<$Res>
    implements _$DailyRoutineCopyWith<$Res> {
  __$DailyRoutineCopyWithImpl(this._self, this._then);

  final _DailyRoutine _self;
  final $Res Function(_DailyRoutine) _then;

/// Create a copy of DailyRoutine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? category = null,Object? label = null,Object? effects = null,Object? effectsWhenBroke = null,}) {
  return _then(_DailyRoutine(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as EventCategory,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,effects: null == effects ? _self.effects : effects // ignore: cast_nullable_to_non_nullable
as StatEffects,effectsWhenBroke: null == effectsWhenBroke ? _self.effectsWhenBroke : effectsWhenBroke // ignore: cast_nullable_to_non_nullable
as StatEffects,
  ));
}

/// Create a copy of DailyRoutine
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatEffectsCopyWith<$Res> get effects {
  
  return $StatEffectsCopyWith<$Res>(_self.effects, (value) {
    return _then(_self.copyWith(effects: value));
  });
}/// Create a copy of DailyRoutine
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatEffectsCopyWith<$Res> get effectsWhenBroke {
  
  return $StatEffectsCopyWith<$Res>(_self.effectsWhenBroke, (value) {
    return _then(_self.copyWith(effectsWhenBroke: value));
  });
}
}

// dart format on
