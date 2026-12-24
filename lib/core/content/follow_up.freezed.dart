// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'follow_up.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FollowUp {

 EventId get eventId; int get afterDays;
/// Create a copy of FollowUp
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FollowUpCopyWith<FollowUp> get copyWith => _$FollowUpCopyWithImpl<FollowUp>(this as FollowUp, _$identity);

  /// Serializes this FollowUp to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FollowUp;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FollowUp&&(identical(other.eventId, _this.eventId) || other.eventId == _this.eventId)&&(identical(other.afterDays, _this.afterDays) || other.afterDays == _this.afterDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FollowUp;
  return Object.hash(runtimeType,_this.eventId,_this.afterDays);
}

@override
String toString() {
  final _this = this as FollowUp;
  return 'FollowUp(eventId: ${_this.eventId}, afterDays: ${_this.afterDays})';
}


}

/// @nodoc
abstract mixin class $FollowUpCopyWith<$Res>  {
  factory $FollowUpCopyWith(FollowUp value, $Res Function(FollowUp) _then) = _$FollowUpCopyWithImpl;
@useResult
$Res call({
 EventId eventId, int afterDays
});




}
/// @nodoc
class _$FollowUpCopyWithImpl<$Res>
    implements $FollowUpCopyWith<$Res> {
  _$FollowUpCopyWithImpl(this._self, this._then);

  final FollowUp _self;
  final $Res Function(FollowUp) _then;

/// Create a copy of FollowUp
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,Object? afterDays = null,}) {
  return _then(FollowUp(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as EventId,afterDays: null == afterDays ? _self.afterDays : afterDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FollowUp].
extension FollowUpPatterns on FollowUp {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FollowUp value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FollowUp() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FollowUp value)  $default,){
final _that = this;
switch (_that) {
case _FollowUp():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FollowUp value)?  $default,){
final _that = this;
switch (_that) {
case _FollowUp() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EventId eventId,  int afterDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FollowUp() when $default != null:
return $default(_that.eventId,_that.afterDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EventId eventId,  int afterDays)  $default,) {final _that = this;
switch (_that) {
case _FollowUp():
return $default(_that.eventId,_that.afterDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EventId eventId,  int afterDays)?  $default,) {final _that = this;
switch (_that) {
case _FollowUp() when $default != null:
return $default(_that.eventId,_that.afterDays);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FollowUp implements FollowUp {
  const _FollowUp({required this.eventId, required this.afterDays});
  factory _FollowUp.fromJson(Map<String, dynamic> json) => _$FollowUpFromJson(json);

@override final  EventId eventId;
@override final  int afterDays;

/// Create a copy of FollowUp
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FollowUpCopyWith<_FollowUp> get copyWith => __$FollowUpCopyWithImpl<_FollowUp>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FollowUpToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FollowUp&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.afterDays, afterDays) || other.afterDays == afterDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,eventId,afterDays);
}

@override
String toString() {
    return 'FollowUp(eventId: $eventId, afterDays: $afterDays)';
}


}

/// @nodoc
abstract mixin class _$FollowUpCopyWith<$Res> implements $FollowUpCopyWith<$Res> {
  factory _$FollowUpCopyWith(_FollowUp value, $Res Function(_FollowUp) _then) = __$FollowUpCopyWithImpl;
@override @useResult
$Res call({
 EventId eventId, int afterDays
});




}
/// @nodoc
class __$FollowUpCopyWithImpl<$Res>
    implements _$FollowUpCopyWith<$Res> {
  __$FollowUpCopyWithImpl(this._self, this._then);

  final _FollowUp _self;
  final $Res Function(_FollowUp) _then;

/// Create a copy of FollowUp
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? afterDays = null,}) {
  return _then(_FollowUp(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as EventId,afterDays: null == afterDays ? _self.afterDays : afterDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
