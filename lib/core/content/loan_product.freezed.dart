// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'loan_product.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoanProduct {

 LoanProductId get id; TemptationType get type; String get lenderName; int get principalRupiah; int get upfrontFeeRupiah; int? get interestRatePerMillionPerDay; SourceId? get interestRateSourceId; int? get lateFeeRatePerMillionPerDay; SourceId? get lateFeeRateSourceId; int get tenorDays; int get installmentCount; EventId? get missedPaymentEventId;
/// Create a copy of LoanProduct
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoanProductCopyWith<LoanProduct> get copyWith => _$LoanProductCopyWithImpl<LoanProduct>(this as LoanProduct, _$identity);

  /// Serializes this LoanProduct to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LoanProduct;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoanProduct&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.lenderName, _this.lenderName) || other.lenderName == _this.lenderName)&&(identical(other.principalRupiah, _this.principalRupiah) || other.principalRupiah == _this.principalRupiah)&&(identical(other.upfrontFeeRupiah, _this.upfrontFeeRupiah) || other.upfrontFeeRupiah == _this.upfrontFeeRupiah)&&(identical(other.interestRatePerMillionPerDay, _this.interestRatePerMillionPerDay) || other.interestRatePerMillionPerDay == _this.interestRatePerMillionPerDay)&&(identical(other.interestRateSourceId, _this.interestRateSourceId) || other.interestRateSourceId == _this.interestRateSourceId)&&(identical(other.lateFeeRatePerMillionPerDay, _this.lateFeeRatePerMillionPerDay) || other.lateFeeRatePerMillionPerDay == _this.lateFeeRatePerMillionPerDay)&&(identical(other.lateFeeRateSourceId, _this.lateFeeRateSourceId) || other.lateFeeRateSourceId == _this.lateFeeRateSourceId)&&(identical(other.tenorDays, _this.tenorDays) || other.tenorDays == _this.tenorDays)&&(identical(other.installmentCount, _this.installmentCount) || other.installmentCount == _this.installmentCount)&&(identical(other.missedPaymentEventId, _this.missedPaymentEventId) || other.missedPaymentEventId == _this.missedPaymentEventId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LoanProduct;
  return Object.hash(runtimeType,_this.id,_this.type,_this.lenderName,_this.principalRupiah,_this.upfrontFeeRupiah,_this.interestRatePerMillionPerDay,_this.interestRateSourceId,_this.lateFeeRatePerMillionPerDay,_this.lateFeeRateSourceId,_this.tenorDays,_this.installmentCount,_this.missedPaymentEventId);
}

@override
String toString() {
  final _this = this as LoanProduct;
  return 'LoanProduct(id: ${_this.id}, type: ${_this.type}, lenderName: ${_this.lenderName}, principalRupiah: ${_this.principalRupiah}, upfrontFeeRupiah: ${_this.upfrontFeeRupiah}, interestRatePerMillionPerDay: ${_this.interestRatePerMillionPerDay}, interestRateSourceId: ${_this.interestRateSourceId}, lateFeeRatePerMillionPerDay: ${_this.lateFeeRatePerMillionPerDay}, lateFeeRateSourceId: ${_this.lateFeeRateSourceId}, tenorDays: ${_this.tenorDays}, installmentCount: ${_this.installmentCount}, missedPaymentEventId: ${_this.missedPaymentEventId})';
}


}

/// @nodoc
abstract mixin class $LoanProductCopyWith<$Res>  {
  factory $LoanProductCopyWith(LoanProduct value, $Res Function(LoanProduct) _then) = _$LoanProductCopyWithImpl;
@useResult
$Res call({
 LoanProductId id, TemptationType type, String lenderName, int principalRupiah, int upfrontFeeRupiah, int? interestRatePerMillionPerDay, SourceId? interestRateSourceId, int? lateFeeRatePerMillionPerDay, SourceId? lateFeeRateSourceId, int tenorDays, int installmentCount, EventId? missedPaymentEventId
});




}
/// @nodoc
class _$LoanProductCopyWithImpl<$Res>
    implements $LoanProductCopyWith<$Res> {
  _$LoanProductCopyWithImpl(this._self, this._then);

  final LoanProduct _self;
  final $Res Function(LoanProduct) _then;

/// Create a copy of LoanProduct
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? lenderName = null,Object? principalRupiah = null,Object? upfrontFeeRupiah = null,Object? interestRatePerMillionPerDay = freezed,Object? interestRateSourceId = freezed,Object? lateFeeRatePerMillionPerDay = freezed,Object? lateFeeRateSourceId = freezed,Object? tenorDays = null,Object? installmentCount = null,Object? missedPaymentEventId = freezed,}) {
  return _then(LoanProduct(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as LoanProductId,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TemptationType,lenderName: null == lenderName ? _self.lenderName : lenderName // ignore: cast_nullable_to_non_nullable
as String,principalRupiah: null == principalRupiah ? _self.principalRupiah : principalRupiah // ignore: cast_nullable_to_non_nullable
as int,upfrontFeeRupiah: null == upfrontFeeRupiah ? _self.upfrontFeeRupiah : upfrontFeeRupiah // ignore: cast_nullable_to_non_nullable
as int,interestRatePerMillionPerDay: freezed == interestRatePerMillionPerDay ? _self.interestRatePerMillionPerDay : interestRatePerMillionPerDay // ignore: cast_nullable_to_non_nullable
as int?,interestRateSourceId: freezed == interestRateSourceId ? _self.interestRateSourceId : interestRateSourceId // ignore: cast_nullable_to_non_nullable
as SourceId?,lateFeeRatePerMillionPerDay: freezed == lateFeeRatePerMillionPerDay ? _self.lateFeeRatePerMillionPerDay : lateFeeRatePerMillionPerDay // ignore: cast_nullable_to_non_nullable
as int?,lateFeeRateSourceId: freezed == lateFeeRateSourceId ? _self.lateFeeRateSourceId : lateFeeRateSourceId // ignore: cast_nullable_to_non_nullable
as SourceId?,tenorDays: null == tenorDays ? _self.tenorDays : tenorDays // ignore: cast_nullable_to_non_nullable
as int,installmentCount: null == installmentCount ? _self.installmentCount : installmentCount // ignore: cast_nullable_to_non_nullable
as int,missedPaymentEventId: freezed == missedPaymentEventId ? _self.missedPaymentEventId : missedPaymentEventId // ignore: cast_nullable_to_non_nullable
as EventId?,
  ));
}

}


/// Adds pattern-matching-related methods to [LoanProduct].
extension LoanProductPatterns on LoanProduct {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoanProduct value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoanProduct() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoanProduct value)  $default,){
final _that = this;
switch (_that) {
case _LoanProduct():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoanProduct value)?  $default,){
final _that = this;
switch (_that) {
case _LoanProduct() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LoanProductId id,  TemptationType type,  String lenderName,  int principalRupiah,  int upfrontFeeRupiah,  int? interestRatePerMillionPerDay,  SourceId? interestRateSourceId,  int? lateFeeRatePerMillionPerDay,  SourceId? lateFeeRateSourceId,  int tenorDays,  int installmentCount,  EventId? missedPaymentEventId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoanProduct() when $default != null:
return $default(_that.id,_that.type,_that.lenderName,_that.principalRupiah,_that.upfrontFeeRupiah,_that.interestRatePerMillionPerDay,_that.interestRateSourceId,_that.lateFeeRatePerMillionPerDay,_that.lateFeeRateSourceId,_that.tenorDays,_that.installmentCount,_that.missedPaymentEventId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LoanProductId id,  TemptationType type,  String lenderName,  int principalRupiah,  int upfrontFeeRupiah,  int? interestRatePerMillionPerDay,  SourceId? interestRateSourceId,  int? lateFeeRatePerMillionPerDay,  SourceId? lateFeeRateSourceId,  int tenorDays,  int installmentCount,  EventId? missedPaymentEventId)  $default,) {final _that = this;
switch (_that) {
case _LoanProduct():
return $default(_that.id,_that.type,_that.lenderName,_that.principalRupiah,_that.upfrontFeeRupiah,_that.interestRatePerMillionPerDay,_that.interestRateSourceId,_that.lateFeeRatePerMillionPerDay,_that.lateFeeRateSourceId,_that.tenorDays,_that.installmentCount,_that.missedPaymentEventId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LoanProductId id,  TemptationType type,  String lenderName,  int principalRupiah,  int upfrontFeeRupiah,  int? interestRatePerMillionPerDay,  SourceId? interestRateSourceId,  int? lateFeeRatePerMillionPerDay,  SourceId? lateFeeRateSourceId,  int tenorDays,  int installmentCount,  EventId? missedPaymentEventId)?  $default,) {final _that = this;
switch (_that) {
case _LoanProduct() when $default != null:
return $default(_that.id,_that.type,_that.lenderName,_that.principalRupiah,_that.upfrontFeeRupiah,_that.interestRatePerMillionPerDay,_that.interestRateSourceId,_that.lateFeeRatePerMillionPerDay,_that.lateFeeRateSourceId,_that.tenorDays,_that.installmentCount,_that.missedPaymentEventId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LoanProduct extends LoanProduct {
  const _LoanProduct({required this.id, required this.type, required this.lenderName, required this.principalRupiah, this.upfrontFeeRupiah = 0, required this.interestRatePerMillionPerDay, this.interestRateSourceId, required this.lateFeeRatePerMillionPerDay, this.lateFeeRateSourceId, required this.tenorDays, this.installmentCount = 1, this.missedPaymentEventId}): super._();
  factory _LoanProduct.fromJson(Map<String, dynamic> json) => _$LoanProductFromJson(json);

@override final  LoanProductId id;
@override final  TemptationType type;
@override final  String lenderName;
@override final  int principalRupiah;
@override@JsonKey() final  int upfrontFeeRupiah;
@override final  int? interestRatePerMillionPerDay;
@override final  SourceId? interestRateSourceId;
@override final  int? lateFeeRatePerMillionPerDay;
@override final  SourceId? lateFeeRateSourceId;
@override final  int tenorDays;
@override@JsonKey() final  int installmentCount;
@override final  EventId? missedPaymentEventId;

/// Create a copy of LoanProduct
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoanProductCopyWith<_LoanProduct> get copyWith => __$LoanProductCopyWithImpl<_LoanProduct>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoanProductToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoanProduct&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.lenderName, lenderName) || other.lenderName == lenderName)&&(identical(other.principalRupiah, principalRupiah) || other.principalRupiah == principalRupiah)&&(identical(other.upfrontFeeRupiah, upfrontFeeRupiah) || other.upfrontFeeRupiah == upfrontFeeRupiah)&&(identical(other.interestRatePerMillionPerDay, interestRatePerMillionPerDay) || other.interestRatePerMillionPerDay == interestRatePerMillionPerDay)&&(identical(other.interestRateSourceId, interestRateSourceId) || other.interestRateSourceId == interestRateSourceId)&&(identical(other.lateFeeRatePerMillionPerDay, lateFeeRatePerMillionPerDay) || other.lateFeeRatePerMillionPerDay == lateFeeRatePerMillionPerDay)&&(identical(other.lateFeeRateSourceId, lateFeeRateSourceId) || other.lateFeeRateSourceId == lateFeeRateSourceId)&&(identical(other.tenorDays, tenorDays) || other.tenorDays == tenorDays)&&(identical(other.installmentCount, installmentCount) || other.installmentCount == installmentCount)&&(identical(other.missedPaymentEventId, missedPaymentEventId) || other.missedPaymentEventId == missedPaymentEventId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,type,lenderName,principalRupiah,upfrontFeeRupiah,interestRatePerMillionPerDay,interestRateSourceId,lateFeeRatePerMillionPerDay,lateFeeRateSourceId,tenorDays,installmentCount,missedPaymentEventId);
}

@override
String toString() {
    return 'LoanProduct(id: $id, type: $type, lenderName: $lenderName, principalRupiah: $principalRupiah, upfrontFeeRupiah: $upfrontFeeRupiah, interestRatePerMillionPerDay: $interestRatePerMillionPerDay, interestRateSourceId: $interestRateSourceId, lateFeeRatePerMillionPerDay: $lateFeeRatePerMillionPerDay, lateFeeRateSourceId: $lateFeeRateSourceId, tenorDays: $tenorDays, installmentCount: $installmentCount, missedPaymentEventId: $missedPaymentEventId)';
}


}

/// @nodoc
abstract mixin class _$LoanProductCopyWith<$Res> implements $LoanProductCopyWith<$Res> {
  factory _$LoanProductCopyWith(_LoanProduct value, $Res Function(_LoanProduct) _then) = __$LoanProductCopyWithImpl;
@override @useResult
$Res call({
 LoanProductId id, TemptationType type, String lenderName, int principalRupiah, int upfrontFeeRupiah, int? interestRatePerMillionPerDay, SourceId? interestRateSourceId, int? lateFeeRatePerMillionPerDay, SourceId? lateFeeRateSourceId, int tenorDays, int installmentCount, EventId? missedPaymentEventId
});




}
/// @nodoc
class __$LoanProductCopyWithImpl<$Res>
    implements _$LoanProductCopyWith<$Res> {
  __$LoanProductCopyWithImpl(this._self, this._then);

  final _LoanProduct _self;
  final $Res Function(_LoanProduct) _then;

/// Create a copy of LoanProduct
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? lenderName = null,Object? principalRupiah = null,Object? upfrontFeeRupiah = null,Object? interestRatePerMillionPerDay = freezed,Object? interestRateSourceId = freezed,Object? lateFeeRatePerMillionPerDay = freezed,Object? lateFeeRateSourceId = freezed,Object? tenorDays = null,Object? installmentCount = null,Object? missedPaymentEventId = freezed,}) {
  return _then(_LoanProduct(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as LoanProductId,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TemptationType,lenderName: null == lenderName ? _self.lenderName : lenderName // ignore: cast_nullable_to_non_nullable
as String,principalRupiah: null == principalRupiah ? _self.principalRupiah : principalRupiah // ignore: cast_nullable_to_non_nullable
as int,upfrontFeeRupiah: null == upfrontFeeRupiah ? _self.upfrontFeeRupiah : upfrontFeeRupiah // ignore: cast_nullable_to_non_nullable
as int,interestRatePerMillionPerDay: freezed == interestRatePerMillionPerDay ? _self.interestRatePerMillionPerDay : interestRatePerMillionPerDay // ignore: cast_nullable_to_non_nullable
as int?,interestRateSourceId: freezed == interestRateSourceId ? _self.interestRateSourceId : interestRateSourceId // ignore: cast_nullable_to_non_nullable
as SourceId?,lateFeeRatePerMillionPerDay: freezed == lateFeeRatePerMillionPerDay ? _self.lateFeeRatePerMillionPerDay : lateFeeRatePerMillionPerDay // ignore: cast_nullable_to_non_nullable
as int?,lateFeeRateSourceId: freezed == lateFeeRateSourceId ? _self.lateFeeRateSourceId : lateFeeRateSourceId // ignore: cast_nullable_to_non_nullable
as SourceId?,tenorDays: null == tenorDays ? _self.tenorDays : tenorDays // ignore: cast_nullable_to_non_nullable
as int,installmentCount: null == installmentCount ? _self.installmentCount : installmentCount // ignore: cast_nullable_to_non_nullable
as int,missedPaymentEventId: freezed == missedPaymentEventId ? _self.missedPaymentEventId : missedPaymentEventId // ignore: cast_nullable_to_non_nullable
as EventId?,
  ));
}


}

// dart format on
