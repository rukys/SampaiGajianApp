// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'investment_scheme.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InvestmentScheme {

 InvestmentSchemeId get id; String get name; int get depositRupiah; int get shownProfitPercent; int get profitShownAfterDays; int get collapseAfterDays;
/// Create a copy of InvestmentScheme
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvestmentSchemeCopyWith<InvestmentScheme> get copyWith => _$InvestmentSchemeCopyWithImpl<InvestmentScheme>(this as InvestmentScheme, _$identity);

  /// Serializes this InvestmentScheme to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InvestmentScheme;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvestmentScheme&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.depositRupiah, _this.depositRupiah) || other.depositRupiah == _this.depositRupiah)&&(identical(other.shownProfitPercent, _this.shownProfitPercent) || other.shownProfitPercent == _this.shownProfitPercent)&&(identical(other.profitShownAfterDays, _this.profitShownAfterDays) || other.profitShownAfterDays == _this.profitShownAfterDays)&&(identical(other.collapseAfterDays, _this.collapseAfterDays) || other.collapseAfterDays == _this.collapseAfterDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InvestmentScheme;
  return Object.hash(runtimeType,_this.id,_this.name,_this.depositRupiah,_this.shownProfitPercent,_this.profitShownAfterDays,_this.collapseAfterDays);
}

@override
String toString() {
  final _this = this as InvestmentScheme;
  return 'InvestmentScheme(id: ${_this.id}, name: ${_this.name}, depositRupiah: ${_this.depositRupiah}, shownProfitPercent: ${_this.shownProfitPercent}, profitShownAfterDays: ${_this.profitShownAfterDays}, collapseAfterDays: ${_this.collapseAfterDays})';
}


}

/// @nodoc
abstract mixin class $InvestmentSchemeCopyWith<$Res>  {
  factory $InvestmentSchemeCopyWith(InvestmentScheme value, $Res Function(InvestmentScheme) _then) = _$InvestmentSchemeCopyWithImpl;
@useResult
$Res call({
 InvestmentSchemeId id, String name, int depositRupiah, int shownProfitPercent, int profitShownAfterDays, int collapseAfterDays
});




}
/// @nodoc
class _$InvestmentSchemeCopyWithImpl<$Res>
    implements $InvestmentSchemeCopyWith<$Res> {
  _$InvestmentSchemeCopyWithImpl(this._self, this._then);

  final InvestmentScheme _self;
  final $Res Function(InvestmentScheme) _then;

/// Create a copy of InvestmentScheme
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? depositRupiah = null,Object? shownProfitPercent = null,Object? profitShownAfterDays = null,Object? collapseAfterDays = null,}) {
  return _then(InvestmentScheme(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as InvestmentSchemeId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,depositRupiah: null == depositRupiah ? _self.depositRupiah : depositRupiah // ignore: cast_nullable_to_non_nullable
as int,shownProfitPercent: null == shownProfitPercent ? _self.shownProfitPercent : shownProfitPercent // ignore: cast_nullable_to_non_nullable
as int,profitShownAfterDays: null == profitShownAfterDays ? _self.profitShownAfterDays : profitShownAfterDays // ignore: cast_nullable_to_non_nullable
as int,collapseAfterDays: null == collapseAfterDays ? _self.collapseAfterDays : collapseAfterDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [InvestmentScheme].
extension InvestmentSchemePatterns on InvestmentScheme {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InvestmentScheme value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InvestmentScheme() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InvestmentScheme value)  $default,){
final _that = this;
switch (_that) {
case _InvestmentScheme():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InvestmentScheme value)?  $default,){
final _that = this;
switch (_that) {
case _InvestmentScheme() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( InvestmentSchemeId id,  String name,  int depositRupiah,  int shownProfitPercent,  int profitShownAfterDays,  int collapseAfterDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InvestmentScheme() when $default != null:
return $default(_that.id,_that.name,_that.depositRupiah,_that.shownProfitPercent,_that.profitShownAfterDays,_that.collapseAfterDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( InvestmentSchemeId id,  String name,  int depositRupiah,  int shownProfitPercent,  int profitShownAfterDays,  int collapseAfterDays)  $default,) {final _that = this;
switch (_that) {
case _InvestmentScheme():
return $default(_that.id,_that.name,_that.depositRupiah,_that.shownProfitPercent,_that.profitShownAfterDays,_that.collapseAfterDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( InvestmentSchemeId id,  String name,  int depositRupiah,  int shownProfitPercent,  int profitShownAfterDays,  int collapseAfterDays)?  $default,) {final _that = this;
switch (_that) {
case _InvestmentScheme() when $default != null:
return $default(_that.id,_that.name,_that.depositRupiah,_that.shownProfitPercent,_that.profitShownAfterDays,_that.collapseAfterDays);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InvestmentScheme implements InvestmentScheme {
  const _InvestmentScheme({required this.id, required this.name, required this.depositRupiah, required this.shownProfitPercent, required this.profitShownAfterDays, required this.collapseAfterDays});
  factory _InvestmentScheme.fromJson(Map<String, dynamic> json) => _$InvestmentSchemeFromJson(json);

@override final  InvestmentSchemeId id;
@override final  String name;
@override final  int depositRupiah;
@override final  int shownProfitPercent;
@override final  int profitShownAfterDays;
@override final  int collapseAfterDays;

/// Create a copy of InvestmentScheme
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvestmentSchemeCopyWith<_InvestmentScheme> get copyWith => __$InvestmentSchemeCopyWithImpl<_InvestmentScheme>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvestmentSchemeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InvestmentScheme&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.depositRupiah, depositRupiah) || other.depositRupiah == depositRupiah)&&(identical(other.shownProfitPercent, shownProfitPercent) || other.shownProfitPercent == shownProfitPercent)&&(identical(other.profitShownAfterDays, profitShownAfterDays) || other.profitShownAfterDays == profitShownAfterDays)&&(identical(other.collapseAfterDays, collapseAfterDays) || other.collapseAfterDays == collapseAfterDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,depositRupiah,shownProfitPercent,profitShownAfterDays,collapseAfterDays);
}

@override
String toString() {
    return 'InvestmentScheme(id: $id, name: $name, depositRupiah: $depositRupiah, shownProfitPercent: $shownProfitPercent, profitShownAfterDays: $profitShownAfterDays, collapseAfterDays: $collapseAfterDays)';
}


}

/// @nodoc
abstract mixin class _$InvestmentSchemeCopyWith<$Res> implements $InvestmentSchemeCopyWith<$Res> {
  factory _$InvestmentSchemeCopyWith(_InvestmentScheme value, $Res Function(_InvestmentScheme) _then) = __$InvestmentSchemeCopyWithImpl;
@override @useResult
$Res call({
 InvestmentSchemeId id, String name, int depositRupiah, int shownProfitPercent, int profitShownAfterDays, int collapseAfterDays
});




}
/// @nodoc
class __$InvestmentSchemeCopyWithImpl<$Res>
    implements _$InvestmentSchemeCopyWith<$Res> {
  __$InvestmentSchemeCopyWithImpl(this._self, this._then);

  final _InvestmentScheme _self;
  final $Res Function(_InvestmentScheme) _then;

/// Create a copy of InvestmentScheme
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? depositRupiah = null,Object? shownProfitPercent = null,Object? profitShownAfterDays = null,Object? collapseAfterDays = null,}) {
  return _then(_InvestmentScheme(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as InvestmentSchemeId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,depositRupiah: null == depositRupiah ? _self.depositRupiah : depositRupiah // ignore: cast_nullable_to_non_nullable
as int,shownProfitPercent: null == shownProfitPercent ? _self.shownProfitPercent : shownProfitPercent // ignore: cast_nullable_to_non_nullable
as int,profitShownAfterDays: null == profitShownAfterDays ? _self.profitShownAfterDays : profitShownAfterDays // ignore: cast_nullable_to_non_nullable
as int,collapseAfterDays: null == collapseAfterDays ? _self.collapseAfterDays : collapseAfterDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
