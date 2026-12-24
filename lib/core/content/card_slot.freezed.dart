// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'card_slot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CardSlot {

 EventCategory get category; int get chancePercent;
/// Create a copy of CardSlot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CardSlotCopyWith<CardSlot> get copyWith => _$CardSlotCopyWithImpl<CardSlot>(this as CardSlot, _$identity);

  /// Serializes this CardSlot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CardSlot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CardSlot&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.chancePercent, _this.chancePercent) || other.chancePercent == _this.chancePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CardSlot;
  return Object.hash(runtimeType,_this.category,_this.chancePercent);
}

@override
String toString() {
  final _this = this as CardSlot;
  return 'CardSlot(category: ${_this.category}, chancePercent: ${_this.chancePercent})';
}


}

/// @nodoc
abstract mixin class $CardSlotCopyWith<$Res>  {
  factory $CardSlotCopyWith(CardSlot value, $Res Function(CardSlot) _then) = _$CardSlotCopyWithImpl;
@useResult
$Res call({
 EventCategory category, int chancePercent
});




}
/// @nodoc
class _$CardSlotCopyWithImpl<$Res>
    implements $CardSlotCopyWith<$Res> {
  _$CardSlotCopyWithImpl(this._self, this._then);

  final CardSlot _self;
  final $Res Function(CardSlot) _then;

/// Create a copy of CardSlot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? category = null,Object? chancePercent = null,}) {
  return _then(CardSlot(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as EventCategory,chancePercent: null == chancePercent ? _self.chancePercent : chancePercent // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CardSlot].
extension CardSlotPatterns on CardSlot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CardSlot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CardSlot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CardSlot value)  $default,){
final _that = this;
switch (_that) {
case _CardSlot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CardSlot value)?  $default,){
final _that = this;
switch (_that) {
case _CardSlot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EventCategory category,  int chancePercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CardSlot() when $default != null:
return $default(_that.category,_that.chancePercent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EventCategory category,  int chancePercent)  $default,) {final _that = this;
switch (_that) {
case _CardSlot():
return $default(_that.category,_that.chancePercent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EventCategory category,  int chancePercent)?  $default,) {final _that = this;
switch (_that) {
case _CardSlot() when $default != null:
return $default(_that.category,_that.chancePercent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CardSlot implements CardSlot {
  const _CardSlot({required this.category, this.chancePercent = 100});
  factory _CardSlot.fromJson(Map<String, dynamic> json) => _$CardSlotFromJson(json);

@override final  EventCategory category;
@override@JsonKey() final  int chancePercent;

/// Create a copy of CardSlot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CardSlotCopyWith<_CardSlot> get copyWith => __$CardSlotCopyWithImpl<_CardSlot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CardSlotToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CardSlot&&(identical(other.category, category) || other.category == category)&&(identical(other.chancePercent, chancePercent) || other.chancePercent == chancePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,category,chancePercent);
}

@override
String toString() {
    return 'CardSlot(category: $category, chancePercent: $chancePercent)';
}


}

/// @nodoc
abstract mixin class _$CardSlotCopyWith<$Res> implements $CardSlotCopyWith<$Res> {
  factory _$CardSlotCopyWith(_CardSlot value, $Res Function(_CardSlot) _then) = __$CardSlotCopyWithImpl;
@override @useResult
$Res call({
 EventCategory category, int chancePercent
});




}
/// @nodoc
class __$CardSlotCopyWithImpl<$Res>
    implements _$CardSlotCopyWith<$Res> {
  __$CardSlotCopyWithImpl(this._self, this._then);

  final _CardSlot _self;
  final $Res Function(_CardSlot) _then;

/// Create a copy of CardSlot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? category = null,Object? chancePercent = null,}) {
  return _then(_CardSlot(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as EventCategory,chancePercent: null == chancePercent ? _self.chancePercent : chancePercent // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
