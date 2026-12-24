// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'starting_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StartingStats {

 int get moneyRupiah; int get energy; int get mood; int get relationships;
/// Create a copy of StartingStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartingStatsCopyWith<StartingStats> get copyWith => _$StartingStatsCopyWithImpl<StartingStats>(this as StartingStats, _$identity);

  /// Serializes this StartingStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StartingStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StartingStats&&(identical(other.moneyRupiah, _this.moneyRupiah) || other.moneyRupiah == _this.moneyRupiah)&&(identical(other.energy, _this.energy) || other.energy == _this.energy)&&(identical(other.mood, _this.mood) || other.mood == _this.mood)&&(identical(other.relationships, _this.relationships) || other.relationships == _this.relationships));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StartingStats;
  return Object.hash(runtimeType,_this.moneyRupiah,_this.energy,_this.mood,_this.relationships);
}

@override
String toString() {
  final _this = this as StartingStats;
  return 'StartingStats(moneyRupiah: ${_this.moneyRupiah}, energy: ${_this.energy}, mood: ${_this.mood}, relationships: ${_this.relationships})';
}


}

/// @nodoc
abstract mixin class $StartingStatsCopyWith<$Res>  {
  factory $StartingStatsCopyWith(StartingStats value, $Res Function(StartingStats) _then) = _$StartingStatsCopyWithImpl;
@useResult
$Res call({
 int moneyRupiah, int energy, int mood, int relationships
});




}
/// @nodoc
class _$StartingStatsCopyWithImpl<$Res>
    implements $StartingStatsCopyWith<$Res> {
  _$StartingStatsCopyWithImpl(this._self, this._then);

  final StartingStats _self;
  final $Res Function(StartingStats) _then;

/// Create a copy of StartingStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? moneyRupiah = null,Object? energy = null,Object? mood = null,Object? relationships = null,}) {
  return _then(StartingStats(
moneyRupiah: null == moneyRupiah ? _self.moneyRupiah : moneyRupiah // ignore: cast_nullable_to_non_nullable
as int,energy: null == energy ? _self.energy : energy // ignore: cast_nullable_to_non_nullable
as int,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as int,relationships: null == relationships ? _self.relationships : relationships // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StartingStats].
extension StartingStatsPatterns on StartingStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StartingStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StartingStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StartingStats value)  $default,){
final _that = this;
switch (_that) {
case _StartingStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StartingStats value)?  $default,){
final _that = this;
switch (_that) {
case _StartingStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int moneyRupiah,  int energy,  int mood,  int relationships)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StartingStats() when $default != null:
return $default(_that.moneyRupiah,_that.energy,_that.mood,_that.relationships);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int moneyRupiah,  int energy,  int mood,  int relationships)  $default,) {final _that = this;
switch (_that) {
case _StartingStats():
return $default(_that.moneyRupiah,_that.energy,_that.mood,_that.relationships);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int moneyRupiah,  int energy,  int mood,  int relationships)?  $default,) {final _that = this;
switch (_that) {
case _StartingStats() when $default != null:
return $default(_that.moneyRupiah,_that.energy,_that.mood,_that.relationships);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StartingStats implements StartingStats {
  const _StartingStats({required this.moneyRupiah, required this.energy, required this.mood, required this.relationships});
  factory _StartingStats.fromJson(Map<String, dynamic> json) => _$StartingStatsFromJson(json);

@override final  int moneyRupiah;
@override final  int energy;
@override final  int mood;
@override final  int relationships;

/// Create a copy of StartingStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StartingStatsCopyWith<_StartingStats> get copyWith => __$StartingStatsCopyWithImpl<_StartingStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StartingStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartingStats&&(identical(other.moneyRupiah, moneyRupiah) || other.moneyRupiah == moneyRupiah)&&(identical(other.energy, energy) || other.energy == energy)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.relationships, relationships) || other.relationships == relationships));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,moneyRupiah,energy,mood,relationships);
}

@override
String toString() {
    return 'StartingStats(moneyRupiah: $moneyRupiah, energy: $energy, mood: $mood, relationships: $relationships)';
}


}

/// @nodoc
abstract mixin class _$StartingStatsCopyWith<$Res> implements $StartingStatsCopyWith<$Res> {
  factory _$StartingStatsCopyWith(_StartingStats value, $Res Function(_StartingStats) _then) = __$StartingStatsCopyWithImpl;
@override @useResult
$Res call({
 int moneyRupiah, int energy, int mood, int relationships
});




}
/// @nodoc
class __$StartingStatsCopyWithImpl<$Res>
    implements _$StartingStatsCopyWith<$Res> {
  __$StartingStatsCopyWithImpl(this._self, this._then);

  final _StartingStats _self;
  final $Res Function(_StartingStats) _then;

/// Create a copy of StartingStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? moneyRupiah = null,Object? energy = null,Object? mood = null,Object? relationships = null,}) {
  return _then(_StartingStats(
moneyRupiah: null == moneyRupiah ? _self.moneyRupiah : moneyRupiah // ignore: cast_nullable_to_non_nullable
as int,energy: null == energy ? _self.energy : energy // ignore: cast_nullable_to_non_nullable
as int,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as int,relationships: null == relationships ? _self.relationships : relationships // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
