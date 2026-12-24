// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scheduled_follow_up.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScheduledFollowUp {

 EventId get eventId; int get dueDay;
/// Create a copy of ScheduledFollowUp
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScheduledFollowUpCopyWith<ScheduledFollowUp> get copyWith => _$ScheduledFollowUpCopyWithImpl<ScheduledFollowUp>(this as ScheduledFollowUp, _$identity);

  /// Serializes this ScheduledFollowUp to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ScheduledFollowUp;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScheduledFollowUp&&(identical(other.eventId, _this.eventId) || other.eventId == _this.eventId)&&(identical(other.dueDay, _this.dueDay) || other.dueDay == _this.dueDay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ScheduledFollowUp;
  return Object.hash(runtimeType,_this.eventId,_this.dueDay);
}

@override
String toString() {
  final _this = this as ScheduledFollowUp;
  return 'ScheduledFollowUp(eventId: ${_this.eventId}, dueDay: ${_this.dueDay})';
}


}

/// @nodoc
abstract mixin class $ScheduledFollowUpCopyWith<$Res>  {
  factory $ScheduledFollowUpCopyWith(ScheduledFollowUp value, $Res Function(ScheduledFollowUp) _then) = _$ScheduledFollowUpCopyWithImpl;
@useResult
$Res call({
 EventId eventId, int dueDay
});




}
/// @nodoc
class _$ScheduledFollowUpCopyWithImpl<$Res>
    implements $ScheduledFollowUpCopyWith<$Res> {
  _$ScheduledFollowUpCopyWithImpl(this._self, this._then);

  final ScheduledFollowUp _self;
  final $Res Function(ScheduledFollowUp) _then;

/// Create a copy of ScheduledFollowUp
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,Object? dueDay = null,}) {
  return _then(ScheduledFollowUp(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as EventId,dueDay: null == dueDay ? _self.dueDay : dueDay // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ScheduledFollowUp].
extension ScheduledFollowUpPatterns on ScheduledFollowUp {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScheduledFollowUp value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScheduledFollowUp() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScheduledFollowUp value)  $default,){
final _that = this;
switch (_that) {
case _ScheduledFollowUp():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScheduledFollowUp value)?  $default,){
final _that = this;
switch (_that) {
case _ScheduledFollowUp() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EventId eventId,  int dueDay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScheduledFollowUp() when $default != null:
return $default(_that.eventId,_that.dueDay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EventId eventId,  int dueDay)  $default,) {final _that = this;
switch (_that) {
case _ScheduledFollowUp():
return $default(_that.eventId,_that.dueDay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EventId eventId,  int dueDay)?  $default,) {final _that = this;
switch (_that) {
case _ScheduledFollowUp() when $default != null:
return $default(_that.eventId,_that.dueDay);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ScheduledFollowUp implements ScheduledFollowUp {
  const _ScheduledFollowUp({required this.eventId, required this.dueDay});
  factory _ScheduledFollowUp.fromJson(Map<String, dynamic> json) => _$ScheduledFollowUpFromJson(json);

@override final  EventId eventId;
@override final  int dueDay;

/// Create a copy of ScheduledFollowUp
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScheduledFollowUpCopyWith<_ScheduledFollowUp> get copyWith => __$ScheduledFollowUpCopyWithImpl<_ScheduledFollowUp>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScheduledFollowUpToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScheduledFollowUp&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.dueDay, dueDay) || other.dueDay == dueDay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,eventId,dueDay);
}

@override
String toString() {
    return 'ScheduledFollowUp(eventId: $eventId, dueDay: $dueDay)';
}


}

/// @nodoc
abstract mixin class _$ScheduledFollowUpCopyWith<$Res> implements $ScheduledFollowUpCopyWith<$Res> {
  factory _$ScheduledFollowUpCopyWith(_ScheduledFollowUp value, $Res Function(_ScheduledFollowUp) _then) = __$ScheduledFollowUpCopyWithImpl;
@override @useResult
$Res call({
 EventId eventId, int dueDay
});




}
/// @nodoc
class __$ScheduledFollowUpCopyWithImpl<$Res>
    implements _$ScheduledFollowUpCopyWith<$Res> {
  __$ScheduledFollowUpCopyWithImpl(this._self, this._then);

  final _ScheduledFollowUp _self;
  final $Res Function(_ScheduledFollowUp) _then;

/// Create a copy of ScheduledFollowUp
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? dueDay = null,}) {
  return _then(_ScheduledFollowUp(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as EventId,dueDay: null == dueDay ? _self.dueDay : dueDay // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
