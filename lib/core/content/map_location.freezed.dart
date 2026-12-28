// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'map_location.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MapLocation {

 int get levelNumber; String get name;
/// Create a copy of MapLocation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MapLocationCopyWith<MapLocation> get copyWith => _$MapLocationCopyWithImpl<MapLocation>(this as MapLocation, _$identity);

  /// Serializes this MapLocation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MapLocation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MapLocation&&(identical(other.levelNumber, _this.levelNumber) || other.levelNumber == _this.levelNumber)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MapLocation;
  return Object.hash(runtimeType,_this.levelNumber,_this.name);
}

@override
String toString() {
  final _this = this as MapLocation;
  return 'MapLocation(levelNumber: ${_this.levelNumber}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $MapLocationCopyWith<$Res>  {
  factory $MapLocationCopyWith(MapLocation value, $Res Function(MapLocation) _then) = _$MapLocationCopyWithImpl;
@useResult
$Res call({
 int levelNumber, String name
});




}
/// @nodoc
class _$MapLocationCopyWithImpl<$Res>
    implements $MapLocationCopyWith<$Res> {
  _$MapLocationCopyWithImpl(this._self, this._then);

  final MapLocation _self;
  final $Res Function(MapLocation) _then;

/// Create a copy of MapLocation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? levelNumber = null,Object? name = null,}) {
  return _then(MapLocation(
levelNumber: null == levelNumber ? _self.levelNumber : levelNumber // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MapLocation].
extension MapLocationPatterns on MapLocation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MapLocation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MapLocation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MapLocation value)  $default,){
final _that = this;
switch (_that) {
case _MapLocation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MapLocation value)?  $default,){
final _that = this;
switch (_that) {
case _MapLocation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int levelNumber,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MapLocation() when $default != null:
return $default(_that.levelNumber,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int levelNumber,  String name)  $default,) {final _that = this;
switch (_that) {
case _MapLocation():
return $default(_that.levelNumber,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int levelNumber,  String name)?  $default,) {final _that = this;
switch (_that) {
case _MapLocation() when $default != null:
return $default(_that.levelNumber,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MapLocation implements MapLocation {
  const _MapLocation({required this.levelNumber, required this.name});
  factory _MapLocation.fromJson(Map<String, dynamic> json) => _$MapLocationFromJson(json);

@override final  int levelNumber;
@override final  String name;

/// Create a copy of MapLocation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MapLocationCopyWith<_MapLocation> get copyWith => __$MapLocationCopyWithImpl<_MapLocation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MapLocationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MapLocation&&(identical(other.levelNumber, levelNumber) || other.levelNumber == levelNumber)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,levelNumber,name);
}

@override
String toString() {
    return 'MapLocation(levelNumber: $levelNumber, name: $name)';
}


}

/// @nodoc
abstract mixin class _$MapLocationCopyWith<$Res> implements $MapLocationCopyWith<$Res> {
  factory _$MapLocationCopyWith(_MapLocation value, $Res Function(_MapLocation) _then) = __$MapLocationCopyWithImpl;
@override @useResult
$Res call({
 int levelNumber, String name
});




}
/// @nodoc
class __$MapLocationCopyWithImpl<$Res>
    implements _$MapLocationCopyWith<$Res> {
  __$MapLocationCopyWithImpl(this._self, this._then);

  final _MapLocation _self;
  final $Res Function(_MapLocation) _then;

/// Create a copy of MapLocation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? levelNumber = null,Object? name = null,}) {
  return _then(_MapLocation(
levelNumber: null == levelNumber ? _self.levelNumber : levelNumber // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
