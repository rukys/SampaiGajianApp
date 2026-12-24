// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'day_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DayPlan {

 PhasePlan get morning; PhasePlan get midday; PhasePlan get events; PhasePlan get night;
/// Create a copy of DayPlan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DayPlanCopyWith<DayPlan> get copyWith => _$DayPlanCopyWithImpl<DayPlan>(this as DayPlan, _$identity);

  /// Serializes this DayPlan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DayPlan;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DayPlan&&(identical(other.morning, _this.morning) || other.morning == _this.morning)&&(identical(other.midday, _this.midday) || other.midday == _this.midday)&&(identical(other.events, _this.events) || other.events == _this.events)&&(identical(other.night, _this.night) || other.night == _this.night));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DayPlan;
  return Object.hash(runtimeType,_this.morning,_this.midday,_this.events,_this.night);
}

@override
String toString() {
  final _this = this as DayPlan;
  return 'DayPlan(morning: ${_this.morning}, midday: ${_this.midday}, events: ${_this.events}, night: ${_this.night})';
}


}

/// @nodoc
abstract mixin class $DayPlanCopyWith<$Res>  {
  factory $DayPlanCopyWith(DayPlan value, $Res Function(DayPlan) _then) = _$DayPlanCopyWithImpl;
@useResult
$Res call({
 PhasePlan morning, PhasePlan midday, PhasePlan events, PhasePlan night
});


$PhasePlanCopyWith<$Res> get morning;$PhasePlanCopyWith<$Res> get midday;$PhasePlanCopyWith<$Res> get events;$PhasePlanCopyWith<$Res> get night;

}
/// @nodoc
class _$DayPlanCopyWithImpl<$Res>
    implements $DayPlanCopyWith<$Res> {
  _$DayPlanCopyWithImpl(this._self, this._then);

  final DayPlan _self;
  final $Res Function(DayPlan) _then;

/// Create a copy of DayPlan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? morning = null,Object? midday = null,Object? events = null,Object? night = null,}) {
  return _then(DayPlan(
morning: null == morning ? _self.morning : morning // ignore: cast_nullable_to_non_nullable
as PhasePlan,midday: null == midday ? _self.midday : midday // ignore: cast_nullable_to_non_nullable
as PhasePlan,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as PhasePlan,night: null == night ? _self.night : night // ignore: cast_nullable_to_non_nullable
as PhasePlan,
  ));
}
/// Create a copy of DayPlan
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhasePlanCopyWith<$Res> get morning {
  
  return $PhasePlanCopyWith<$Res>(_self.morning, (value) {
    return _then(_self.copyWith(morning: value));
  });
}/// Create a copy of DayPlan
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhasePlanCopyWith<$Res> get midday {
  
  return $PhasePlanCopyWith<$Res>(_self.midday, (value) {
    return _then(_self.copyWith(midday: value));
  });
}/// Create a copy of DayPlan
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhasePlanCopyWith<$Res> get events {
  
  return $PhasePlanCopyWith<$Res>(_self.events, (value) {
    return _then(_self.copyWith(events: value));
  });
}/// Create a copy of DayPlan
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhasePlanCopyWith<$Res> get night {
  
  return $PhasePlanCopyWith<$Res>(_self.night, (value) {
    return _then(_self.copyWith(night: value));
  });
}
}


/// Adds pattern-matching-related methods to [DayPlan].
extension DayPlanPatterns on DayPlan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DayPlan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DayPlan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DayPlan value)  $default,){
final _that = this;
switch (_that) {
case _DayPlan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DayPlan value)?  $default,){
final _that = this;
switch (_that) {
case _DayPlan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PhasePlan morning,  PhasePlan midday,  PhasePlan events,  PhasePlan night)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DayPlan() when $default != null:
return $default(_that.morning,_that.midday,_that.events,_that.night);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PhasePlan morning,  PhasePlan midday,  PhasePlan events,  PhasePlan night)  $default,) {final _that = this;
switch (_that) {
case _DayPlan():
return $default(_that.morning,_that.midday,_that.events,_that.night);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PhasePlan morning,  PhasePlan midday,  PhasePlan events,  PhasePlan night)?  $default,) {final _that = this;
switch (_that) {
case _DayPlan() when $default != null:
return $default(_that.morning,_that.midday,_that.events,_that.night);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DayPlan extends DayPlan {
  const _DayPlan({this.morning = const PhasePlan(), this.midday = const PhasePlan(), this.events = const PhasePlan(), this.night = const PhasePlan()}): super._();
  factory _DayPlan.fromJson(Map<String, dynamic> json) => _$DayPlanFromJson(json);

@override@JsonKey() final  PhasePlan morning;
@override@JsonKey() final  PhasePlan midday;
@override@JsonKey() final  PhasePlan events;
@override@JsonKey() final  PhasePlan night;

/// Create a copy of DayPlan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DayPlanCopyWith<_DayPlan> get copyWith => __$DayPlanCopyWithImpl<_DayPlan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DayPlanToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DayPlan&&(identical(other.morning, morning) || other.morning == morning)&&(identical(other.midday, midday) || other.midday == midday)&&(identical(other.events, events) || other.events == events)&&(identical(other.night, night) || other.night == night));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,morning,midday,events,night);
}

@override
String toString() {
    return 'DayPlan(morning: $morning, midday: $midday, events: $events, night: $night)';
}


}

/// @nodoc
abstract mixin class _$DayPlanCopyWith<$Res> implements $DayPlanCopyWith<$Res> {
  factory _$DayPlanCopyWith(_DayPlan value, $Res Function(_DayPlan) _then) = __$DayPlanCopyWithImpl;
@override @useResult
$Res call({
 PhasePlan morning, PhasePlan midday, PhasePlan events, PhasePlan night
});


@override $PhasePlanCopyWith<$Res> get morning;@override $PhasePlanCopyWith<$Res> get midday;@override $PhasePlanCopyWith<$Res> get events;@override $PhasePlanCopyWith<$Res> get night;

}
/// @nodoc
class __$DayPlanCopyWithImpl<$Res>
    implements _$DayPlanCopyWith<$Res> {
  __$DayPlanCopyWithImpl(this._self, this._then);

  final _DayPlan _self;
  final $Res Function(_DayPlan) _then;

/// Create a copy of DayPlan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? morning = null,Object? midday = null,Object? events = null,Object? night = null,}) {
  return _then(_DayPlan(
morning: null == morning ? _self.morning : morning // ignore: cast_nullable_to_non_nullable
as PhasePlan,midday: null == midday ? _self.midday : midday // ignore: cast_nullable_to_non_nullable
as PhasePlan,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as PhasePlan,night: null == night ? _self.night : night // ignore: cast_nullable_to_non_nullable
as PhasePlan,
  ));
}

/// Create a copy of DayPlan
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhasePlanCopyWith<$Res> get morning {
  
  return $PhasePlanCopyWith<$Res>(_self.morning, (value) {
    return _then(_self.copyWith(morning: value));
  });
}/// Create a copy of DayPlan
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhasePlanCopyWith<$Res> get midday {
  
  return $PhasePlanCopyWith<$Res>(_self.midday, (value) {
    return _then(_self.copyWith(midday: value));
  });
}/// Create a copy of DayPlan
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhasePlanCopyWith<$Res> get events {
  
  return $PhasePlanCopyWith<$Res>(_self.events, (value) {
    return _then(_self.copyWith(events: value));
  });
}/// Create a copy of DayPlan
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhasePlanCopyWith<$Res> get night {
  
  return $PhasePlanCopyWith<$Res>(_self.night, (value) {
    return _then(_self.copyWith(night: value));
  });
}
}

// dart format on
