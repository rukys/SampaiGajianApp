// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'player_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlayerStats {

 int get moneyRupiah; int get energy; int get mood; int get relationships; int get gamblingAddiction; int? get creditScore;
/// Create a copy of PlayerStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayerStatsCopyWith<PlayerStats> get copyWith => _$PlayerStatsCopyWithImpl<PlayerStats>(this as PlayerStats, _$identity);

  /// Serializes this PlayerStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlayerStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayerStats&&(identical(other.moneyRupiah, _this.moneyRupiah) || other.moneyRupiah == _this.moneyRupiah)&&(identical(other.energy, _this.energy) || other.energy == _this.energy)&&(identical(other.mood, _this.mood) || other.mood == _this.mood)&&(identical(other.relationships, _this.relationships) || other.relationships == _this.relationships)&&(identical(other.gamblingAddiction, _this.gamblingAddiction) || other.gamblingAddiction == _this.gamblingAddiction)&&(identical(other.creditScore, _this.creditScore) || other.creditScore == _this.creditScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlayerStats;
  return Object.hash(runtimeType,_this.moneyRupiah,_this.energy,_this.mood,_this.relationships,_this.gamblingAddiction,_this.creditScore);
}

@override
String toString() {
  final _this = this as PlayerStats;
  return 'PlayerStats(moneyRupiah: ${_this.moneyRupiah}, energy: ${_this.energy}, mood: ${_this.mood}, relationships: ${_this.relationships}, gamblingAddiction: ${_this.gamblingAddiction}, creditScore: ${_this.creditScore})';
}


}

/// @nodoc
abstract mixin class $PlayerStatsCopyWith<$Res>  {
  factory $PlayerStatsCopyWith(PlayerStats value, $Res Function(PlayerStats) _then) = _$PlayerStatsCopyWithImpl;
@useResult
$Res call({
 int moneyRupiah, int energy, int mood, int relationships, int gamblingAddiction, int? creditScore
});




}
/// @nodoc
class _$PlayerStatsCopyWithImpl<$Res>
    implements $PlayerStatsCopyWith<$Res> {
  _$PlayerStatsCopyWithImpl(this._self, this._then);

  final PlayerStats _self;
  final $Res Function(PlayerStats) _then;

/// Create a copy of PlayerStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? moneyRupiah = null,Object? energy = null,Object? mood = null,Object? relationships = null,Object? gamblingAddiction = null,Object? creditScore = freezed,}) {
  return _then(PlayerStats(
moneyRupiah: null == moneyRupiah ? _self.moneyRupiah : moneyRupiah // ignore: cast_nullable_to_non_nullable
as int,energy: null == energy ? _self.energy : energy // ignore: cast_nullable_to_non_nullable
as int,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as int,relationships: null == relationships ? _self.relationships : relationships // ignore: cast_nullable_to_non_nullable
as int,gamblingAddiction: null == gamblingAddiction ? _self.gamblingAddiction : gamblingAddiction // ignore: cast_nullable_to_non_nullable
as int,creditScore: freezed == creditScore ? _self.creditScore : creditScore // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PlayerStats].
extension PlayerStatsPatterns on PlayerStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlayerStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlayerStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlayerStats value)  $default,){
final _that = this;
switch (_that) {
case _PlayerStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlayerStats value)?  $default,){
final _that = this;
switch (_that) {
case _PlayerStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int moneyRupiah,  int energy,  int mood,  int relationships,  int gamblingAddiction,  int? creditScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayerStats() when $default != null:
return $default(_that.moneyRupiah,_that.energy,_that.mood,_that.relationships,_that.gamblingAddiction,_that.creditScore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int moneyRupiah,  int energy,  int mood,  int relationships,  int gamblingAddiction,  int? creditScore)  $default,) {final _that = this;
switch (_that) {
case _PlayerStats():
return $default(_that.moneyRupiah,_that.energy,_that.mood,_that.relationships,_that.gamblingAddiction,_that.creditScore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int moneyRupiah,  int energy,  int mood,  int relationships,  int gamblingAddiction,  int? creditScore)?  $default,) {final _that = this;
switch (_that) {
case _PlayerStats() when $default != null:
return $default(_that.moneyRupiah,_that.energy,_that.mood,_that.relationships,_that.gamblingAddiction,_that.creditScore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlayerStats implements PlayerStats {
  const _PlayerStats({required this.moneyRupiah, required this.energy, required this.mood, required this.relationships, this.gamblingAddiction = 0, this.creditScore});
  factory _PlayerStats.fromJson(Map<String, dynamic> json) => _$PlayerStatsFromJson(json);

@override final  int moneyRupiah;
@override final  int energy;
@override final  int mood;
@override final  int relationships;
@override@JsonKey() final  int gamblingAddiction;
@override final  int? creditScore;

/// Create a copy of PlayerStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayerStatsCopyWith<_PlayerStats> get copyWith => __$PlayerStatsCopyWithImpl<_PlayerStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlayerStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayerStats&&(identical(other.moneyRupiah, moneyRupiah) || other.moneyRupiah == moneyRupiah)&&(identical(other.energy, energy) || other.energy == energy)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.relationships, relationships) || other.relationships == relationships)&&(identical(other.gamblingAddiction, gamblingAddiction) || other.gamblingAddiction == gamblingAddiction)&&(identical(other.creditScore, creditScore) || other.creditScore == creditScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,moneyRupiah,energy,mood,relationships,gamblingAddiction,creditScore);
}

@override
String toString() {
    return 'PlayerStats(moneyRupiah: $moneyRupiah, energy: $energy, mood: $mood, relationships: $relationships, gamblingAddiction: $gamblingAddiction, creditScore: $creditScore)';
}


}

/// @nodoc
abstract mixin class _$PlayerStatsCopyWith<$Res> implements $PlayerStatsCopyWith<$Res> {
  factory _$PlayerStatsCopyWith(_PlayerStats value, $Res Function(_PlayerStats) _then) = __$PlayerStatsCopyWithImpl;
@override @useResult
$Res call({
 int moneyRupiah, int energy, int mood, int relationships, int gamblingAddiction, int? creditScore
});




}
/// @nodoc
class __$PlayerStatsCopyWithImpl<$Res>
    implements _$PlayerStatsCopyWith<$Res> {
  __$PlayerStatsCopyWithImpl(this._self, this._then);

  final _PlayerStats _self;
  final $Res Function(_PlayerStats) _then;

/// Create a copy of PlayerStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? moneyRupiah = null,Object? energy = null,Object? mood = null,Object? relationships = null,Object? gamblingAddiction = null,Object? creditScore = freezed,}) {
  return _then(_PlayerStats(
moneyRupiah: null == moneyRupiah ? _self.moneyRupiah : moneyRupiah // ignore: cast_nullable_to_non_nullable
as int,energy: null == energy ? _self.energy : energy // ignore: cast_nullable_to_non_nullable
as int,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as int,relationships: null == relationships ? _self.relationships : relationships // ignore: cast_nullable_to_non_nullable
as int,gamblingAddiction: null == gamblingAddiction ? _self.gamblingAddiction : gamblingAddiction // ignore: cast_nullable_to_non_nullable
as int,creditScore: freezed == creditScore ? _self.creditScore : creditScore // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
