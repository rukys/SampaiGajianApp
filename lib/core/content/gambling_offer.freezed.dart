// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gambling_offer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GamblingOffer {

 GamblingOfferId get id; int get stakeRupiah; int get payoutRupiah; int get winChancePercent;
/// Create a copy of GamblingOffer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GamblingOfferCopyWith<GamblingOffer> get copyWith => _$GamblingOfferCopyWithImpl<GamblingOffer>(this as GamblingOffer, _$identity);

  /// Serializes this GamblingOffer to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GamblingOffer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GamblingOffer&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.stakeRupiah, _this.stakeRupiah) || other.stakeRupiah == _this.stakeRupiah)&&(identical(other.payoutRupiah, _this.payoutRupiah) || other.payoutRupiah == _this.payoutRupiah)&&(identical(other.winChancePercent, _this.winChancePercent) || other.winChancePercent == _this.winChancePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GamblingOffer;
  return Object.hash(runtimeType,_this.id,_this.stakeRupiah,_this.payoutRupiah,_this.winChancePercent);
}

@override
String toString() {
  final _this = this as GamblingOffer;
  return 'GamblingOffer(id: ${_this.id}, stakeRupiah: ${_this.stakeRupiah}, payoutRupiah: ${_this.payoutRupiah}, winChancePercent: ${_this.winChancePercent})';
}


}

/// @nodoc
abstract mixin class $GamblingOfferCopyWith<$Res>  {
  factory $GamblingOfferCopyWith(GamblingOffer value, $Res Function(GamblingOffer) _then) = _$GamblingOfferCopyWithImpl;
@useResult
$Res call({
 GamblingOfferId id, int stakeRupiah, int payoutRupiah, int winChancePercent
});




}
/// @nodoc
class _$GamblingOfferCopyWithImpl<$Res>
    implements $GamblingOfferCopyWith<$Res> {
  _$GamblingOfferCopyWithImpl(this._self, this._then);

  final GamblingOffer _self;
  final $Res Function(GamblingOffer) _then;

/// Create a copy of GamblingOffer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? stakeRupiah = null,Object? payoutRupiah = null,Object? winChancePercent = null,}) {
  return _then(GamblingOffer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as GamblingOfferId,stakeRupiah: null == stakeRupiah ? _self.stakeRupiah : stakeRupiah // ignore: cast_nullable_to_non_nullable
as int,payoutRupiah: null == payoutRupiah ? _self.payoutRupiah : payoutRupiah // ignore: cast_nullable_to_non_nullable
as int,winChancePercent: null == winChancePercent ? _self.winChancePercent : winChancePercent // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [GamblingOffer].
extension GamblingOfferPatterns on GamblingOffer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GamblingOffer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GamblingOffer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GamblingOffer value)  $default,){
final _that = this;
switch (_that) {
case _GamblingOffer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GamblingOffer value)?  $default,){
final _that = this;
switch (_that) {
case _GamblingOffer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GamblingOfferId id,  int stakeRupiah,  int payoutRupiah,  int winChancePercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GamblingOffer() when $default != null:
return $default(_that.id,_that.stakeRupiah,_that.payoutRupiah,_that.winChancePercent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GamblingOfferId id,  int stakeRupiah,  int payoutRupiah,  int winChancePercent)  $default,) {final _that = this;
switch (_that) {
case _GamblingOffer():
return $default(_that.id,_that.stakeRupiah,_that.payoutRupiah,_that.winChancePercent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GamblingOfferId id,  int stakeRupiah,  int payoutRupiah,  int winChancePercent)?  $default,) {final _that = this;
switch (_that) {
case _GamblingOffer() when $default != null:
return $default(_that.id,_that.stakeRupiah,_that.payoutRupiah,_that.winChancePercent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GamblingOffer implements GamblingOffer {
  const _GamblingOffer({required this.id, required this.stakeRupiah, required this.payoutRupiah, required this.winChancePercent});
  factory _GamblingOffer.fromJson(Map<String, dynamic> json) => _$GamblingOfferFromJson(json);

@override final  GamblingOfferId id;
@override final  int stakeRupiah;
@override final  int payoutRupiah;
@override final  int winChancePercent;

/// Create a copy of GamblingOffer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GamblingOfferCopyWith<_GamblingOffer> get copyWith => __$GamblingOfferCopyWithImpl<_GamblingOffer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GamblingOfferToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GamblingOffer&&(identical(other.id, id) || other.id == id)&&(identical(other.stakeRupiah, stakeRupiah) || other.stakeRupiah == stakeRupiah)&&(identical(other.payoutRupiah, payoutRupiah) || other.payoutRupiah == payoutRupiah)&&(identical(other.winChancePercent, winChancePercent) || other.winChancePercent == winChancePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,stakeRupiah,payoutRupiah,winChancePercent);
}

@override
String toString() {
    return 'GamblingOffer(id: $id, stakeRupiah: $stakeRupiah, payoutRupiah: $payoutRupiah, winChancePercent: $winChancePercent)';
}


}

/// @nodoc
abstract mixin class _$GamblingOfferCopyWith<$Res> implements $GamblingOfferCopyWith<$Res> {
  factory _$GamblingOfferCopyWith(_GamblingOffer value, $Res Function(_GamblingOffer) _then) = __$GamblingOfferCopyWithImpl;
@override @useResult
$Res call({
 GamblingOfferId id, int stakeRupiah, int payoutRupiah, int winChancePercent
});




}
/// @nodoc
class __$GamblingOfferCopyWithImpl<$Res>
    implements _$GamblingOfferCopyWith<$Res> {
  __$GamblingOfferCopyWithImpl(this._self, this._then);

  final _GamblingOffer _self;
  final $Res Function(_GamblingOffer) _then;

/// Create a copy of GamblingOffer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? stakeRupiah = null,Object? payoutRupiah = null,Object? winChancePercent = null,}) {
  return _then(_GamblingOffer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as GamblingOfferId,stakeRupiah: null == stakeRupiah ? _self.stakeRupiah : stakeRupiah // ignore: cast_nullable_to_non_nullable
as int,payoutRupiah: null == payoutRupiah ? _self.payoutRupiah : payoutRupiah // ignore: cast_nullable_to_non_nullable
as int,winChancePercent: null == winChancePercent ? _self.winChancePercent : winChancePercent // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
