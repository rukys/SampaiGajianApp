// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'phase_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PhasePlan {

 List<CardSlot> get slots; int get minRandomCards; int get maxRandomCards;
/// Create a copy of PhasePlan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhasePlanCopyWith<PhasePlan> get copyWith => _$PhasePlanCopyWithImpl<PhasePlan>(this as PhasePlan, _$identity);

  /// Serializes this PhasePlan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PhasePlan;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhasePlan&&const DeepCollectionEquality().equals(other.slots, _this.slots)&&(identical(other.minRandomCards, _this.minRandomCards) || other.minRandomCards == _this.minRandomCards)&&(identical(other.maxRandomCards, _this.maxRandomCards) || other.maxRandomCards == _this.maxRandomCards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PhasePlan;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.slots),_this.minRandomCards,_this.maxRandomCards);
}

@override
String toString() {
  final _this = this as PhasePlan;
  return 'PhasePlan(slots: ${_this.slots}, minRandomCards: ${_this.minRandomCards}, maxRandomCards: ${_this.maxRandomCards})';
}


}

/// @nodoc
abstract mixin class $PhasePlanCopyWith<$Res>  {
  factory $PhasePlanCopyWith(PhasePlan value, $Res Function(PhasePlan) _then) = _$PhasePlanCopyWithImpl;
@useResult
$Res call({
 List<CardSlot> slots, int minRandomCards, int maxRandomCards
});




}
/// @nodoc
class _$PhasePlanCopyWithImpl<$Res>
    implements $PhasePlanCopyWith<$Res> {
  _$PhasePlanCopyWithImpl(this._self, this._then);

  final PhasePlan _self;
  final $Res Function(PhasePlan) _then;

/// Create a copy of PhasePlan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slots = null,Object? minRandomCards = null,Object? maxRandomCards = null,}) {
  return _then(PhasePlan(
slots: null == slots ? _self.slots : slots // ignore: cast_nullable_to_non_nullable
as List<CardSlot>,minRandomCards: null == minRandomCards ? _self.minRandomCards : minRandomCards // ignore: cast_nullable_to_non_nullable
as int,maxRandomCards: null == maxRandomCards ? _self.maxRandomCards : maxRandomCards // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PhasePlan].
extension PhasePlanPatterns on PhasePlan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhasePlan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhasePlan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhasePlan value)  $default,){
final _that = this;
switch (_that) {
case _PhasePlan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhasePlan value)?  $default,){
final _that = this;
switch (_that) {
case _PhasePlan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CardSlot> slots,  int minRandomCards,  int maxRandomCards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhasePlan() when $default != null:
return $default(_that.slots,_that.minRandomCards,_that.maxRandomCards);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CardSlot> slots,  int minRandomCards,  int maxRandomCards)  $default,) {final _that = this;
switch (_that) {
case _PhasePlan():
return $default(_that.slots,_that.minRandomCards,_that.maxRandomCards);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CardSlot> slots,  int minRandomCards,  int maxRandomCards)?  $default,) {final _that = this;
switch (_that) {
case _PhasePlan() when $default != null:
return $default(_that.slots,_that.minRandomCards,_that.maxRandomCards);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PhasePlan implements PhasePlan {
  const _PhasePlan({ List<CardSlot> slots = const <CardSlot>[], this.minRandomCards = 0, this.maxRandomCards = 0}): _slots = slots;
  factory _PhasePlan.fromJson(Map<String, dynamic> json) => _$PhasePlanFromJson(json);

 final  List<CardSlot> _slots;
@override@JsonKey() List<CardSlot> get slots {
  if (_slots is EqualUnmodifiableListView) return _slots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_slots);
}

@override@JsonKey() final  int minRandomCards;
@override@JsonKey() final  int maxRandomCards;

/// Create a copy of PhasePlan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhasePlanCopyWith<_PhasePlan> get copyWith => __$PhasePlanCopyWithImpl<_PhasePlan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PhasePlanToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhasePlan&&const DeepCollectionEquality().equals(other.slots, _slots)&&(identical(other.minRandomCards, minRandomCards) || other.minRandomCards == minRandomCards)&&(identical(other.maxRandomCards, maxRandomCards) || other.maxRandomCards == maxRandomCards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_slots),minRandomCards,maxRandomCards);
}

@override
String toString() {
    return 'PhasePlan(slots: $slots, minRandomCards: $minRandomCards, maxRandomCards: $maxRandomCards)';
}


}

/// @nodoc
abstract mixin class _$PhasePlanCopyWith<$Res> implements $PhasePlanCopyWith<$Res> {
  factory _$PhasePlanCopyWith(_PhasePlan value, $Res Function(_PhasePlan) _then) = __$PhasePlanCopyWithImpl;
@override @useResult
$Res call({
 List<CardSlot> slots, int minRandomCards, int maxRandomCards
});




}
/// @nodoc
class __$PhasePlanCopyWithImpl<$Res>
    implements _$PhasePlanCopyWith<$Res> {
  __$PhasePlanCopyWithImpl(this._self, this._then);

  final _PhasePlan _self;
  final $Res Function(_PhasePlan) _then;

/// Create a copy of PhasePlan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slots = null,Object? minRandomCards = null,Object? maxRandomCards = null,}) {
  return _then(_PhasePlan(
slots: null == slots ? _self._slots : slots // ignore: cast_nullable_to_non_nullable
as List<CardSlot>,minRandomCards: null == minRandomCards ? _self.minRandomCards : minRandomCards // ignore: cast_nullable_to_non_nullable
as int,maxRandomCards: null == maxRandomCards ? _self.maxRandomCards : maxRandomCards // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
