// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stat_effects.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StatEffects {

@JsonKey(name: 'money') int get moneyRupiah; int get energy; int get mood; int get relationships; int get gamblingAddiction;
/// Create a copy of StatEffects
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatEffectsCopyWith<StatEffects> get copyWith => _$StatEffectsCopyWithImpl<StatEffects>(this as StatEffects, _$identity);

  /// Serializes this StatEffects to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StatEffects;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatEffects&&(identical(other.moneyRupiah, _this.moneyRupiah) || other.moneyRupiah == _this.moneyRupiah)&&(identical(other.energy, _this.energy) || other.energy == _this.energy)&&(identical(other.mood, _this.mood) || other.mood == _this.mood)&&(identical(other.relationships, _this.relationships) || other.relationships == _this.relationships)&&(identical(other.gamblingAddiction, _this.gamblingAddiction) || other.gamblingAddiction == _this.gamblingAddiction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StatEffects;
  return Object.hash(runtimeType,_this.moneyRupiah,_this.energy,_this.mood,_this.relationships,_this.gamblingAddiction);
}

@override
String toString() {
  final _this = this as StatEffects;
  return 'StatEffects(moneyRupiah: ${_this.moneyRupiah}, energy: ${_this.energy}, mood: ${_this.mood}, relationships: ${_this.relationships}, gamblingAddiction: ${_this.gamblingAddiction})';
}


}

/// @nodoc
abstract mixin class $StatEffectsCopyWith<$Res>  {
  factory $StatEffectsCopyWith(StatEffects value, $Res Function(StatEffects) _then) = _$StatEffectsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'money') int moneyRupiah, int energy, int mood, int relationships, int gamblingAddiction
});




}
/// @nodoc
class _$StatEffectsCopyWithImpl<$Res>
    implements $StatEffectsCopyWith<$Res> {
  _$StatEffectsCopyWithImpl(this._self, this._then);

  final StatEffects _self;
  final $Res Function(StatEffects) _then;

/// Create a copy of StatEffects
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? moneyRupiah = null,Object? energy = null,Object? mood = null,Object? relationships = null,Object? gamblingAddiction = null,}) {
  return _then(StatEffects(
moneyRupiah: null == moneyRupiah ? _self.moneyRupiah : moneyRupiah // ignore: cast_nullable_to_non_nullable
as int,energy: null == energy ? _self.energy : energy // ignore: cast_nullable_to_non_nullable
as int,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as int,relationships: null == relationships ? _self.relationships : relationships // ignore: cast_nullable_to_non_nullable
as int,gamblingAddiction: null == gamblingAddiction ? _self.gamblingAddiction : gamblingAddiction // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StatEffects].
extension StatEffectsPatterns on StatEffects {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatEffects value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatEffects() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatEffects value)  $default,){
final _that = this;
switch (_that) {
case _StatEffects():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatEffects value)?  $default,){
final _that = this;
switch (_that) {
case _StatEffects() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'money')  int moneyRupiah,  int energy,  int mood,  int relationships,  int gamblingAddiction)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatEffects() when $default != null:
return $default(_that.moneyRupiah,_that.energy,_that.mood,_that.relationships,_that.gamblingAddiction);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'money')  int moneyRupiah,  int energy,  int mood,  int relationships,  int gamblingAddiction)  $default,) {final _that = this;
switch (_that) {
case _StatEffects():
return $default(_that.moneyRupiah,_that.energy,_that.mood,_that.relationships,_that.gamblingAddiction);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'money')  int moneyRupiah,  int energy,  int mood,  int relationships,  int gamblingAddiction)?  $default,) {final _that = this;
switch (_that) {
case _StatEffects() when $default != null:
return $default(_that.moneyRupiah,_that.energy,_that.mood,_that.relationships,_that.gamblingAddiction);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatEffects implements StatEffects {
  const _StatEffects({@JsonKey(name: 'money') this.moneyRupiah = 0, this.energy = 0, this.mood = 0, this.relationships = 0, this.gamblingAddiction = 0});
  factory _StatEffects.fromJson(Map<String, dynamic> json) => _$StatEffectsFromJson(json);

@override@JsonKey(name: 'money') final  int moneyRupiah;
@override@JsonKey() final  int energy;
@override@JsonKey() final  int mood;
@override@JsonKey() final  int relationships;
@override@JsonKey() final  int gamblingAddiction;

/// Create a copy of StatEffects
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatEffectsCopyWith<_StatEffects> get copyWith => __$StatEffectsCopyWithImpl<_StatEffects>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatEffectsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatEffects&&(identical(other.moneyRupiah, moneyRupiah) || other.moneyRupiah == moneyRupiah)&&(identical(other.energy, energy) || other.energy == energy)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.relationships, relationships) || other.relationships == relationships)&&(identical(other.gamblingAddiction, gamblingAddiction) || other.gamblingAddiction == gamblingAddiction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,moneyRupiah,energy,mood,relationships,gamblingAddiction);
}

@override
String toString() {
    return 'StatEffects(moneyRupiah: $moneyRupiah, energy: $energy, mood: $mood, relationships: $relationships, gamblingAddiction: $gamblingAddiction)';
}


}

/// @nodoc
abstract mixin class _$StatEffectsCopyWith<$Res> implements $StatEffectsCopyWith<$Res> {
  factory _$StatEffectsCopyWith(_StatEffects value, $Res Function(_StatEffects) _then) = __$StatEffectsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'money') int moneyRupiah, int energy, int mood, int relationships, int gamblingAddiction
});




}
/// @nodoc
class __$StatEffectsCopyWithImpl<$Res>
    implements _$StatEffectsCopyWith<$Res> {
  __$StatEffectsCopyWithImpl(this._self, this._then);

  final _StatEffects _self;
  final $Res Function(_StatEffects) _then;

/// Create a copy of StatEffects
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? moneyRupiah = null,Object? energy = null,Object? mood = null,Object? relationships = null,Object? gamblingAddiction = null,}) {
  return _then(_StatEffects(
moneyRupiah: null == moneyRupiah ? _self.moneyRupiah : moneyRupiah // ignore: cast_nullable_to_non_nullable
as int,energy: null == energy ? _self.energy : energy // ignore: cast_nullable_to_non_nullable
as int,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as int,relationships: null == relationships ? _self.relationships : relationships // ignore: cast_nullable_to_non_nullable
as int,gamblingAddiction: null == gamblingAddiction ? _self.gamblingAddiction : gamblingAddiction // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
