// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'city_price.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CityPrice {

 String get id; String get label; int? get amountRupiah; SourceId get sourceId;
/// Create a copy of CityPrice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CityPriceCopyWith<CityPrice> get copyWith => _$CityPriceCopyWithImpl<CityPrice>(this as CityPrice, _$identity);

  /// Serializes this CityPrice to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CityPrice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CityPrice&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.amountRupiah, _this.amountRupiah) || other.amountRupiah == _this.amountRupiah)&&(identical(other.sourceId, _this.sourceId) || other.sourceId == _this.sourceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CityPrice;
  return Object.hash(runtimeType,_this.id,_this.label,_this.amountRupiah,_this.sourceId);
}

@override
String toString() {
  final _this = this as CityPrice;
  return 'CityPrice(id: ${_this.id}, label: ${_this.label}, amountRupiah: ${_this.amountRupiah}, sourceId: ${_this.sourceId})';
}


}

/// @nodoc
abstract mixin class $CityPriceCopyWith<$Res>  {
  factory $CityPriceCopyWith(CityPrice value, $Res Function(CityPrice) _then) = _$CityPriceCopyWithImpl;
@useResult
$Res call({
 String id, String label, int? amountRupiah, SourceId sourceId
});




}
/// @nodoc
class _$CityPriceCopyWithImpl<$Res>
    implements $CityPriceCopyWith<$Res> {
  _$CityPriceCopyWithImpl(this._self, this._then);

  final CityPrice _self;
  final $Res Function(CityPrice) _then;

/// Create a copy of CityPrice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? amountRupiah = freezed,Object? sourceId = null,}) {
  return _then(CityPrice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,amountRupiah: freezed == amountRupiah ? _self.amountRupiah : amountRupiah // ignore: cast_nullable_to_non_nullable
as int?,sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as SourceId,
  ));
}

}


/// Adds pattern-matching-related methods to [CityPrice].
extension CityPricePatterns on CityPrice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CityPrice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CityPrice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CityPrice value)  $default,){
final _that = this;
switch (_that) {
case _CityPrice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CityPrice value)?  $default,){
final _that = this;
switch (_that) {
case _CityPrice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String label,  int? amountRupiah,  SourceId sourceId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CityPrice() when $default != null:
return $default(_that.id,_that.label,_that.amountRupiah,_that.sourceId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String label,  int? amountRupiah,  SourceId sourceId)  $default,) {final _that = this;
switch (_that) {
case _CityPrice():
return $default(_that.id,_that.label,_that.amountRupiah,_that.sourceId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String label,  int? amountRupiah,  SourceId sourceId)?  $default,) {final _that = this;
switch (_that) {
case _CityPrice() when $default != null:
return $default(_that.id,_that.label,_that.amountRupiah,_that.sourceId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CityPrice implements CityPrice {
  const _CityPrice({required this.id, required this.label, required this.amountRupiah, required this.sourceId});
  factory _CityPrice.fromJson(Map<String, dynamic> json) => _$CityPriceFromJson(json);

@override final  String id;
@override final  String label;
@override final  int? amountRupiah;
@override final  SourceId sourceId;

/// Create a copy of CityPrice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CityPriceCopyWith<_CityPrice> get copyWith => __$CityPriceCopyWithImpl<_CityPrice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CityPriceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CityPrice&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.amountRupiah, amountRupiah) || other.amountRupiah == amountRupiah)&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label,amountRupiah,sourceId);
}

@override
String toString() {
    return 'CityPrice(id: $id, label: $label, amountRupiah: $amountRupiah, sourceId: $sourceId)';
}


}

/// @nodoc
abstract mixin class _$CityPriceCopyWith<$Res> implements $CityPriceCopyWith<$Res> {
  factory _$CityPriceCopyWith(_CityPrice value, $Res Function(_CityPrice) _then) = __$CityPriceCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, int? amountRupiah, SourceId sourceId
});




}
/// @nodoc
class __$CityPriceCopyWithImpl<$Res>
    implements _$CityPriceCopyWith<$Res> {
  __$CityPriceCopyWithImpl(this._self, this._then);

  final _CityPrice _self;
  final $Res Function(_CityPrice) _then;

/// Create a copy of CityPrice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? amountRupiah = freezed,Object? sourceId = null,}) {
  return _then(_CityPrice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,amountRupiah: freezed == amountRupiah ? _self.amountRupiah : amountRupiah // ignore: cast_nullable_to_non_nullable
as int?,sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as SourceId,
  ));
}


}

// dart format on
