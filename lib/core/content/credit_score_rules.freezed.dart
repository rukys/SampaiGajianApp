// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'credit_score_rules.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreditScoreRules {

 int get startingScore; int get bestScore; int get worstScore; int get latePaymentIncrease;
/// Create a copy of CreditScoreRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreditScoreRulesCopyWith<CreditScoreRules> get copyWith => _$CreditScoreRulesCopyWithImpl<CreditScoreRules>(this as CreditScoreRules, _$identity);

  /// Serializes this CreditScoreRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreditScoreRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreditScoreRules&&(identical(other.startingScore, _this.startingScore) || other.startingScore == _this.startingScore)&&(identical(other.bestScore, _this.bestScore) || other.bestScore == _this.bestScore)&&(identical(other.worstScore, _this.worstScore) || other.worstScore == _this.worstScore)&&(identical(other.latePaymentIncrease, _this.latePaymentIncrease) || other.latePaymentIncrease == _this.latePaymentIncrease));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreditScoreRules;
  return Object.hash(runtimeType,_this.startingScore,_this.bestScore,_this.worstScore,_this.latePaymentIncrease);
}

@override
String toString() {
  final _this = this as CreditScoreRules;
  return 'CreditScoreRules(startingScore: ${_this.startingScore}, bestScore: ${_this.bestScore}, worstScore: ${_this.worstScore}, latePaymentIncrease: ${_this.latePaymentIncrease})';
}


}

/// @nodoc
abstract mixin class $CreditScoreRulesCopyWith<$Res>  {
  factory $CreditScoreRulesCopyWith(CreditScoreRules value, $Res Function(CreditScoreRules) _then) = _$CreditScoreRulesCopyWithImpl;
@useResult
$Res call({
 int startingScore, int bestScore, int worstScore, int latePaymentIncrease
});




}
/// @nodoc
class _$CreditScoreRulesCopyWithImpl<$Res>
    implements $CreditScoreRulesCopyWith<$Res> {
  _$CreditScoreRulesCopyWithImpl(this._self, this._then);

  final CreditScoreRules _self;
  final $Res Function(CreditScoreRules) _then;

/// Create a copy of CreditScoreRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? startingScore = null,Object? bestScore = null,Object? worstScore = null,Object? latePaymentIncrease = null,}) {
  return _then(CreditScoreRules(
startingScore: null == startingScore ? _self.startingScore : startingScore // ignore: cast_nullable_to_non_nullable
as int,bestScore: null == bestScore ? _self.bestScore : bestScore // ignore: cast_nullable_to_non_nullable
as int,worstScore: null == worstScore ? _self.worstScore : worstScore // ignore: cast_nullable_to_non_nullable
as int,latePaymentIncrease: null == latePaymentIncrease ? _self.latePaymentIncrease : latePaymentIncrease // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CreditScoreRules].
extension CreditScoreRulesPatterns on CreditScoreRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreditScoreRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreditScoreRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreditScoreRules value)  $default,){
final _that = this;
switch (_that) {
case _CreditScoreRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreditScoreRules value)?  $default,){
final _that = this;
switch (_that) {
case _CreditScoreRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int startingScore,  int bestScore,  int worstScore,  int latePaymentIncrease)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreditScoreRules() when $default != null:
return $default(_that.startingScore,_that.bestScore,_that.worstScore,_that.latePaymentIncrease);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int startingScore,  int bestScore,  int worstScore,  int latePaymentIncrease)  $default,) {final _that = this;
switch (_that) {
case _CreditScoreRules():
return $default(_that.startingScore,_that.bestScore,_that.worstScore,_that.latePaymentIncrease);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int startingScore,  int bestScore,  int worstScore,  int latePaymentIncrease)?  $default,) {final _that = this;
switch (_that) {
case _CreditScoreRules() when $default != null:
return $default(_that.startingScore,_that.bestScore,_that.worstScore,_that.latePaymentIncrease);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreditScoreRules implements CreditScoreRules {
  const _CreditScoreRules({this.startingScore = 1, this.bestScore = 1, this.worstScore = 5, this.latePaymentIncrease = 1});
  factory _CreditScoreRules.fromJson(Map<String, dynamic> json) => _$CreditScoreRulesFromJson(json);

@override@JsonKey() final  int startingScore;
@override@JsonKey() final  int bestScore;
@override@JsonKey() final  int worstScore;
@override@JsonKey() final  int latePaymentIncrease;

/// Create a copy of CreditScoreRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreditScoreRulesCopyWith<_CreditScoreRules> get copyWith => __$CreditScoreRulesCopyWithImpl<_CreditScoreRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreditScoreRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreditScoreRules&&(identical(other.startingScore, startingScore) || other.startingScore == startingScore)&&(identical(other.bestScore, bestScore) || other.bestScore == bestScore)&&(identical(other.worstScore, worstScore) || other.worstScore == worstScore)&&(identical(other.latePaymentIncrease, latePaymentIncrease) || other.latePaymentIncrease == latePaymentIncrease));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,startingScore,bestScore,worstScore,latePaymentIncrease);
}

@override
String toString() {
    return 'CreditScoreRules(startingScore: $startingScore, bestScore: $bestScore, worstScore: $worstScore, latePaymentIncrease: $latePaymentIncrease)';
}


}

/// @nodoc
abstract mixin class _$CreditScoreRulesCopyWith<$Res> implements $CreditScoreRulesCopyWith<$Res> {
  factory _$CreditScoreRulesCopyWith(_CreditScoreRules value, $Res Function(_CreditScoreRules) _then) = __$CreditScoreRulesCopyWithImpl;
@override @useResult
$Res call({
 int startingScore, int bestScore, int worstScore, int latePaymentIncrease
});




}
/// @nodoc
class __$CreditScoreRulesCopyWithImpl<$Res>
    implements _$CreditScoreRulesCopyWith<$Res> {
  __$CreditScoreRulesCopyWithImpl(this._self, this._then);

  final _CreditScoreRules _self;
  final $Res Function(_CreditScoreRules) _then;

/// Create a copy of CreditScoreRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? startingScore = null,Object? bestScore = null,Object? worstScore = null,Object? latePaymentIncrease = null,}) {
  return _then(_CreditScoreRules(
startingScore: null == startingScore ? _self.startingScore : startingScore // ignore: cast_nullable_to_non_nullable
as int,bestScore: null == bestScore ? _self.bestScore : bestScore // ignore: cast_nullable_to_non_nullable
as int,worstScore: null == worstScore ? _self.worstScore : worstScore // ignore: cast_nullable_to_non_nullable
as int,latePaymentIncrease: null == latePaymentIncrease ? _self.latePaymentIncrease : latePaymentIncrease // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
