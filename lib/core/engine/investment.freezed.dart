// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'investment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Investment {

 InvestmentSchemeId get schemeId; String get schemeName; int get depositedRupiah; int get shownProfitPercent; int get profitShownDay; int get collapseDay;
/// Create a copy of Investment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvestmentCopyWith<Investment> get copyWith => _$InvestmentCopyWithImpl<Investment>(this as Investment, _$identity);

  /// Serializes this Investment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Investment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Investment&&(identical(other.schemeId, _this.schemeId) || other.schemeId == _this.schemeId)&&(identical(other.schemeName, _this.schemeName) || other.schemeName == _this.schemeName)&&(identical(other.depositedRupiah, _this.depositedRupiah) || other.depositedRupiah == _this.depositedRupiah)&&(identical(other.shownProfitPercent, _this.shownProfitPercent) || other.shownProfitPercent == _this.shownProfitPercent)&&(identical(other.profitShownDay, _this.profitShownDay) || other.profitShownDay == _this.profitShownDay)&&(identical(other.collapseDay, _this.collapseDay) || other.collapseDay == _this.collapseDay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Investment;
  return Object.hash(runtimeType,_this.schemeId,_this.schemeName,_this.depositedRupiah,_this.shownProfitPercent,_this.profitShownDay,_this.collapseDay);
}

@override
String toString() {
  final _this = this as Investment;
  return 'Investment(schemeId: ${_this.schemeId}, schemeName: ${_this.schemeName}, depositedRupiah: ${_this.depositedRupiah}, shownProfitPercent: ${_this.shownProfitPercent}, profitShownDay: ${_this.profitShownDay}, collapseDay: ${_this.collapseDay})';
}


}

/// @nodoc
abstract mixin class $InvestmentCopyWith<$Res>  {
  factory $InvestmentCopyWith(Investment value, $Res Function(Investment) _then) = _$InvestmentCopyWithImpl;
@useResult
$Res call({
 InvestmentSchemeId schemeId, String schemeName, int depositedRupiah, int shownProfitPercent, int profitShownDay, int collapseDay
});




}
/// @nodoc
class _$InvestmentCopyWithImpl<$Res>
    implements $InvestmentCopyWith<$Res> {
  _$InvestmentCopyWithImpl(this._self, this._then);

  final Investment _self;
  final $Res Function(Investment) _then;

/// Create a copy of Investment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemeId = null,Object? schemeName = null,Object? depositedRupiah = null,Object? shownProfitPercent = null,Object? profitShownDay = null,Object? collapseDay = null,}) {
  return _then(Investment(
schemeId: null == schemeId ? _self.schemeId : schemeId // ignore: cast_nullable_to_non_nullable
as InvestmentSchemeId,schemeName: null == schemeName ? _self.schemeName : schemeName // ignore: cast_nullable_to_non_nullable
as String,depositedRupiah: null == depositedRupiah ? _self.depositedRupiah : depositedRupiah // ignore: cast_nullable_to_non_nullable
as int,shownProfitPercent: null == shownProfitPercent ? _self.shownProfitPercent : shownProfitPercent // ignore: cast_nullable_to_non_nullable
as int,profitShownDay: null == profitShownDay ? _self.profitShownDay : profitShownDay // ignore: cast_nullable_to_non_nullable
as int,collapseDay: null == collapseDay ? _self.collapseDay : collapseDay // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Investment].
extension InvestmentPatterns on Investment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Investment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Investment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Investment value)  $default,){
final _that = this;
switch (_that) {
case _Investment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Investment value)?  $default,){
final _that = this;
switch (_that) {
case _Investment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( InvestmentSchemeId schemeId,  String schemeName,  int depositedRupiah,  int shownProfitPercent,  int profitShownDay,  int collapseDay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Investment() when $default != null:
return $default(_that.schemeId,_that.schemeName,_that.depositedRupiah,_that.shownProfitPercent,_that.profitShownDay,_that.collapseDay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( InvestmentSchemeId schemeId,  String schemeName,  int depositedRupiah,  int shownProfitPercent,  int profitShownDay,  int collapseDay)  $default,) {final _that = this;
switch (_that) {
case _Investment():
return $default(_that.schemeId,_that.schemeName,_that.depositedRupiah,_that.shownProfitPercent,_that.profitShownDay,_that.collapseDay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( InvestmentSchemeId schemeId,  String schemeName,  int depositedRupiah,  int shownProfitPercent,  int profitShownDay,  int collapseDay)?  $default,) {final _that = this;
switch (_that) {
case _Investment() when $default != null:
return $default(_that.schemeId,_that.schemeName,_that.depositedRupiah,_that.shownProfitPercent,_that.profitShownDay,_that.collapseDay);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Investment extends Investment {
  const _Investment({required this.schemeId, required this.schemeName, required this.depositedRupiah, required this.shownProfitPercent, required this.profitShownDay, required this.collapseDay}): super._();
  factory _Investment.fromJson(Map<String, dynamic> json) => _$InvestmentFromJson(json);

@override final  InvestmentSchemeId schemeId;
@override final  String schemeName;
@override final  int depositedRupiah;
@override final  int shownProfitPercent;
@override final  int profitShownDay;
@override final  int collapseDay;

/// Create a copy of Investment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvestmentCopyWith<_Investment> get copyWith => __$InvestmentCopyWithImpl<_Investment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvestmentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Investment&&(identical(other.schemeId, schemeId) || other.schemeId == schemeId)&&(identical(other.schemeName, schemeName) || other.schemeName == schemeName)&&(identical(other.depositedRupiah, depositedRupiah) || other.depositedRupiah == depositedRupiah)&&(identical(other.shownProfitPercent, shownProfitPercent) || other.shownProfitPercent == shownProfitPercent)&&(identical(other.profitShownDay, profitShownDay) || other.profitShownDay == profitShownDay)&&(identical(other.collapseDay, collapseDay) || other.collapseDay == collapseDay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schemeId,schemeName,depositedRupiah,shownProfitPercent,profitShownDay,collapseDay);
}

@override
String toString() {
    return 'Investment(schemeId: $schemeId, schemeName: $schemeName, depositedRupiah: $depositedRupiah, shownProfitPercent: $shownProfitPercent, profitShownDay: $profitShownDay, collapseDay: $collapseDay)';
}


}

/// @nodoc
abstract mixin class _$InvestmentCopyWith<$Res> implements $InvestmentCopyWith<$Res> {
  factory _$InvestmentCopyWith(_Investment value, $Res Function(_Investment) _then) = __$InvestmentCopyWithImpl;
@override @useResult
$Res call({
 InvestmentSchemeId schemeId, String schemeName, int depositedRupiah, int shownProfitPercent, int profitShownDay, int collapseDay
});




}
/// @nodoc
class __$InvestmentCopyWithImpl<$Res>
    implements _$InvestmentCopyWith<$Res> {
  __$InvestmentCopyWithImpl(this._self, this._then);

  final _Investment _self;
  final $Res Function(_Investment) _then;

/// Create a copy of Investment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemeId = null,Object? schemeName = null,Object? depositedRupiah = null,Object? shownProfitPercent = null,Object? profitShownDay = null,Object? collapseDay = null,}) {
  return _then(_Investment(
schemeId: null == schemeId ? _self.schemeId : schemeId // ignore: cast_nullable_to_non_nullable
as InvestmentSchemeId,schemeName: null == schemeName ? _self.schemeName : schemeName // ignore: cast_nullable_to_non_nullable
as String,depositedRupiah: null == depositedRupiah ? _self.depositedRupiah : depositedRupiah // ignore: cast_nullable_to_non_nullable
as int,shownProfitPercent: null == shownProfitPercent ? _self.shownProfitPercent : shownProfitPercent // ignore: cast_nullable_to_non_nullable
as int,profitShownDay: null == profitShownDay ? _self.profitShownDay : profitShownDay // ignore: cast_nullable_to_non_nullable
as int,collapseDay: null == collapseDay ? _self.collapseDay : collapseDay // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
