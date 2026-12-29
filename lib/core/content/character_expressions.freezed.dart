// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'character_expressions.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CharacterExpressions {

 String get happy; String get stressed; String get sick;
/// Create a copy of CharacterExpressions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterExpressionsCopyWith<CharacterExpressions> get copyWith => _$CharacterExpressionsCopyWithImpl<CharacterExpressions>(this as CharacterExpressions, _$identity);

  /// Serializes this CharacterExpressions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CharacterExpressions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterExpressions&&(identical(other.happy, _this.happy) || other.happy == _this.happy)&&(identical(other.stressed, _this.stressed) || other.stressed == _this.stressed)&&(identical(other.sick, _this.sick) || other.sick == _this.sick));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CharacterExpressions;
  return Object.hash(runtimeType,_this.happy,_this.stressed,_this.sick);
}

@override
String toString() {
  final _this = this as CharacterExpressions;
  return 'CharacterExpressions(happy: ${_this.happy}, stressed: ${_this.stressed}, sick: ${_this.sick})';
}


}

/// @nodoc
abstract mixin class $CharacterExpressionsCopyWith<$Res>  {
  factory $CharacterExpressionsCopyWith(CharacterExpressions value, $Res Function(CharacterExpressions) _then) = _$CharacterExpressionsCopyWithImpl;
@useResult
$Res call({
 String happy, String stressed, String sick
});




}
/// @nodoc
class _$CharacterExpressionsCopyWithImpl<$Res>
    implements $CharacterExpressionsCopyWith<$Res> {
  _$CharacterExpressionsCopyWithImpl(this._self, this._then);

  final CharacterExpressions _self;
  final $Res Function(CharacterExpressions) _then;

/// Create a copy of CharacterExpressions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? happy = null,Object? stressed = null,Object? sick = null,}) {
  return _then(CharacterExpressions(
happy: null == happy ? _self.happy : happy // ignore: cast_nullable_to_non_nullable
as String,stressed: null == stressed ? _self.stressed : stressed // ignore: cast_nullable_to_non_nullable
as String,sick: null == sick ? _self.sick : sick // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CharacterExpressions].
extension CharacterExpressionsPatterns on CharacterExpressions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CharacterExpressions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CharacterExpressions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CharacterExpressions value)  $default,){
final _that = this;
switch (_that) {
case _CharacterExpressions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CharacterExpressions value)?  $default,){
final _that = this;
switch (_that) {
case _CharacterExpressions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String happy,  String stressed,  String sick)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CharacterExpressions() when $default != null:
return $default(_that.happy,_that.stressed,_that.sick);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String happy,  String stressed,  String sick)  $default,) {final _that = this;
switch (_that) {
case _CharacterExpressions():
return $default(_that.happy,_that.stressed,_that.sick);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String happy,  String stressed,  String sick)?  $default,) {final _that = this;
switch (_that) {
case _CharacterExpressions() when $default != null:
return $default(_that.happy,_that.stressed,_that.sick);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CharacterExpressions implements CharacterExpressions {
  const _CharacterExpressions({required this.happy, required this.stressed, required this.sick});
  factory _CharacterExpressions.fromJson(Map<String, dynamic> json) => _$CharacterExpressionsFromJson(json);

@override final  String happy;
@override final  String stressed;
@override final  String sick;

/// Create a copy of CharacterExpressions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CharacterExpressionsCopyWith<_CharacterExpressions> get copyWith => __$CharacterExpressionsCopyWithImpl<_CharacterExpressions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CharacterExpressionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CharacterExpressions&&(identical(other.happy, happy) || other.happy == happy)&&(identical(other.stressed, stressed) || other.stressed == stressed)&&(identical(other.sick, sick) || other.sick == sick));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,happy,stressed,sick);
}

@override
String toString() {
    return 'CharacterExpressions(happy: $happy, stressed: $stressed, sick: $sick)';
}


}

/// @nodoc
abstract mixin class _$CharacterExpressionsCopyWith<$Res> implements $CharacterExpressionsCopyWith<$Res> {
  factory _$CharacterExpressionsCopyWith(_CharacterExpressions value, $Res Function(_CharacterExpressions) _then) = __$CharacterExpressionsCopyWithImpl;
@override @useResult
$Res call({
 String happy, String stressed, String sick
});




}
/// @nodoc
class __$CharacterExpressionsCopyWithImpl<$Res>
    implements _$CharacterExpressionsCopyWith<$Res> {
  __$CharacterExpressionsCopyWithImpl(this._self, this._then);

  final _CharacterExpressions _self;
  final $Res Function(_CharacterExpressions) _then;

/// Create a copy of CharacterExpressions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? happy = null,Object? stressed = null,Object? sick = null,}) {
  return _then(_CharacterExpressions(
happy: null == happy ? _self.happy : happy // ignore: cast_nullable_to_non_nullable
as String,stressed: null == stressed ? _self.stressed : stressed // ignore: cast_nullable_to_non_nullable
as String,sick: null == sick ? _self.sick : sick // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
