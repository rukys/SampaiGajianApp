// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scheduled_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScheduledEvent {

 EventId get eventId; List<EventId> get alternativeEventIds; int get minDay; int get maxDay;
/// Create a copy of ScheduledEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScheduledEventCopyWith<ScheduledEvent> get copyWith => _$ScheduledEventCopyWithImpl<ScheduledEvent>(this as ScheduledEvent, _$identity);

  /// Serializes this ScheduledEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ScheduledEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScheduledEvent&&(identical(other.eventId, _this.eventId) || other.eventId == _this.eventId)&&const DeepCollectionEquality().equals(other.alternativeEventIds, _this.alternativeEventIds)&&(identical(other.minDay, _this.minDay) || other.minDay == _this.minDay)&&(identical(other.maxDay, _this.maxDay) || other.maxDay == _this.maxDay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ScheduledEvent;
  return Object.hash(runtimeType,_this.eventId,const DeepCollectionEquality().hash(_this.alternativeEventIds),_this.minDay,_this.maxDay);
}

@override
String toString() {
  final _this = this as ScheduledEvent;
  return 'ScheduledEvent(eventId: ${_this.eventId}, alternativeEventIds: ${_this.alternativeEventIds}, minDay: ${_this.minDay}, maxDay: ${_this.maxDay})';
}


}

/// @nodoc
abstract mixin class $ScheduledEventCopyWith<$Res>  {
  factory $ScheduledEventCopyWith(ScheduledEvent value, $Res Function(ScheduledEvent) _then) = _$ScheduledEventCopyWithImpl;
@useResult
$Res call({
 EventId eventId, List<EventId> alternativeEventIds, int minDay, int maxDay
});




}
/// @nodoc
class _$ScheduledEventCopyWithImpl<$Res>
    implements $ScheduledEventCopyWith<$Res> {
  _$ScheduledEventCopyWithImpl(this._self, this._then);

  final ScheduledEvent _self;
  final $Res Function(ScheduledEvent) _then;

/// Create a copy of ScheduledEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,Object? alternativeEventIds = null,Object? minDay = null,Object? maxDay = null,}) {
  return _then(ScheduledEvent(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as EventId,alternativeEventIds: null == alternativeEventIds ? _self.alternativeEventIds : alternativeEventIds // ignore: cast_nullable_to_non_nullable
as List<EventId>,minDay: null == minDay ? _self.minDay : minDay // ignore: cast_nullable_to_non_nullable
as int,maxDay: null == maxDay ? _self.maxDay : maxDay // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ScheduledEvent].
extension ScheduledEventPatterns on ScheduledEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScheduledEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScheduledEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScheduledEvent value)  $default,){
final _that = this;
switch (_that) {
case _ScheduledEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScheduledEvent value)?  $default,){
final _that = this;
switch (_that) {
case _ScheduledEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EventId eventId,  List<EventId> alternativeEventIds,  int minDay,  int maxDay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScheduledEvent() when $default != null:
return $default(_that.eventId,_that.alternativeEventIds,_that.minDay,_that.maxDay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EventId eventId,  List<EventId> alternativeEventIds,  int minDay,  int maxDay)  $default,) {final _that = this;
switch (_that) {
case _ScheduledEvent():
return $default(_that.eventId,_that.alternativeEventIds,_that.minDay,_that.maxDay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EventId eventId,  List<EventId> alternativeEventIds,  int minDay,  int maxDay)?  $default,) {final _that = this;
switch (_that) {
case _ScheduledEvent() when $default != null:
return $default(_that.eventId,_that.alternativeEventIds,_that.minDay,_that.maxDay);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ScheduledEvent extends ScheduledEvent {
  const _ScheduledEvent({required this.eventId,  List<EventId> alternativeEventIds = const <EventId>[], required this.minDay, required this.maxDay}): _alternativeEventIds = alternativeEventIds,super._();
  factory _ScheduledEvent.fromJson(Map<String, dynamic> json) => _$ScheduledEventFromJson(json);

@override final  EventId eventId;
 final  List<EventId> _alternativeEventIds;
@override@JsonKey() List<EventId> get alternativeEventIds {
  if (_alternativeEventIds is EqualUnmodifiableListView) return _alternativeEventIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_alternativeEventIds);
}

@override final  int minDay;
@override final  int maxDay;

/// Create a copy of ScheduledEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScheduledEventCopyWith<_ScheduledEvent> get copyWith => __$ScheduledEventCopyWithImpl<_ScheduledEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScheduledEventToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScheduledEvent&&(identical(other.eventId, eventId) || other.eventId == eventId)&&const DeepCollectionEquality().equals(other.alternativeEventIds, _alternativeEventIds)&&(identical(other.minDay, minDay) || other.minDay == minDay)&&(identical(other.maxDay, maxDay) || other.maxDay == maxDay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,eventId,const DeepCollectionEquality().hash(_alternativeEventIds),minDay,maxDay);
}

@override
String toString() {
    return 'ScheduledEvent(eventId: $eventId, alternativeEventIds: $alternativeEventIds, minDay: $minDay, maxDay: $maxDay)';
}


}

/// @nodoc
abstract mixin class _$ScheduledEventCopyWith<$Res> implements $ScheduledEventCopyWith<$Res> {
  factory _$ScheduledEventCopyWith(_ScheduledEvent value, $Res Function(_ScheduledEvent) _then) = __$ScheduledEventCopyWithImpl;
@override @useResult
$Res call({
 EventId eventId, List<EventId> alternativeEventIds, int minDay, int maxDay
});




}
/// @nodoc
class __$ScheduledEventCopyWithImpl<$Res>
    implements _$ScheduledEventCopyWith<$Res> {
  __$ScheduledEventCopyWithImpl(this._self, this._then);

  final _ScheduledEvent _self;
  final $Res Function(_ScheduledEvent) _then;

/// Create a copy of ScheduledEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? alternativeEventIds = null,Object? minDay = null,Object? maxDay = null,}) {
  return _then(_ScheduledEvent(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as EventId,alternativeEventIds: null == alternativeEventIds ? _self._alternativeEventIds : alternativeEventIds // ignore: cast_nullable_to_non_nullable
as List<EventId>,minDay: null == minDay ? _self.minDay : minDay // ignore: cast_nullable_to_non_nullable
as int,maxDay: null == maxDay ? _self.maxDay : maxDay // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
