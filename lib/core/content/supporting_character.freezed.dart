// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'supporting_character.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SupportingCharacter {

 String get id; String get name; String? get portrait;
/// Create a copy of SupportingCharacter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupportingCharacterCopyWith<SupportingCharacter> get copyWith => _$SupportingCharacterCopyWithImpl<SupportingCharacter>(this as SupportingCharacter, _$identity);

  /// Serializes this SupportingCharacter to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SupportingCharacter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupportingCharacter&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.portrait, _this.portrait) || other.portrait == _this.portrait));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupportingCharacter;
  return Object.hash(runtimeType,_this.id,_this.name,_this.portrait);
}

@override
String toString() {
  final _this = this as SupportingCharacter;
  return 'SupportingCharacter(id: ${_this.id}, name: ${_this.name}, portrait: ${_this.portrait})';
}


}

/// @nodoc
abstract mixin class $SupportingCharacterCopyWith<$Res>  {
  factory $SupportingCharacterCopyWith(SupportingCharacter value, $Res Function(SupportingCharacter) _then) = _$SupportingCharacterCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? portrait
});




}
/// @nodoc
class _$SupportingCharacterCopyWithImpl<$Res>
    implements $SupportingCharacterCopyWith<$Res> {
  _$SupportingCharacterCopyWithImpl(this._self, this._then);

  final SupportingCharacter _self;
  final $Res Function(SupportingCharacter) _then;

/// Create a copy of SupportingCharacter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? portrait = freezed,}) {
  return _then(SupportingCharacter(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,portrait: freezed == portrait ? _self.portrait : portrait // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SupportingCharacter].
extension SupportingCharacterPatterns on SupportingCharacter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupportingCharacter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupportingCharacter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupportingCharacter value)  $default,){
final _that = this;
switch (_that) {
case _SupportingCharacter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupportingCharacter value)?  $default,){
final _that = this;
switch (_that) {
case _SupportingCharacter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? portrait)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupportingCharacter() when $default != null:
return $default(_that.id,_that.name,_that.portrait);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? portrait)  $default,) {final _that = this;
switch (_that) {
case _SupportingCharacter():
return $default(_that.id,_that.name,_that.portrait);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? portrait)?  $default,) {final _that = this;
switch (_that) {
case _SupportingCharacter() when $default != null:
return $default(_that.id,_that.name,_that.portrait);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SupportingCharacter implements SupportingCharacter {
  const _SupportingCharacter({required this.id, required this.name, this.portrait});
  factory _SupportingCharacter.fromJson(Map<String, dynamic> json) => _$SupportingCharacterFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? portrait;

/// Create a copy of SupportingCharacter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupportingCharacterCopyWith<_SupportingCharacter> get copyWith => __$SupportingCharacterCopyWithImpl<_SupportingCharacter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupportingCharacterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupportingCharacter&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.portrait, portrait) || other.portrait == portrait));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,portrait);
}

@override
String toString() {
    return 'SupportingCharacter(id: $id, name: $name, portrait: $portrait)';
}


}

/// @nodoc
abstract mixin class _$SupportingCharacterCopyWith<$Res> implements $SupportingCharacterCopyWith<$Res> {
  factory _$SupportingCharacterCopyWith(_SupportingCharacter value, $Res Function(_SupportingCharacter) _then) = __$SupportingCharacterCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? portrait
});




}
/// @nodoc
class __$SupportingCharacterCopyWithImpl<$Res>
    implements _$SupportingCharacterCopyWith<$Res> {
  __$SupportingCharacterCopyWithImpl(this._self, this._then);

  final _SupportingCharacter _self;
  final $Res Function(_SupportingCharacter) _then;

/// Create a copy of SupportingCharacter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? portrait = freezed,}) {
  return _then(_SupportingCharacter(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,portrait: freezed == portrait ? _self.portrait : portrait // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
