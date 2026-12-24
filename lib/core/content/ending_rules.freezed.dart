// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ending_rules.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EndingRules {

 int get nearZeroMoneyMaxRupiah; int get debtLimitRupiah; int get badDebtOverdueDays; String? get tuningNotes;
/// Create a copy of EndingRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EndingRulesCopyWith<EndingRules> get copyWith => _$EndingRulesCopyWithImpl<EndingRules>(this as EndingRules, _$identity);

  /// Serializes this EndingRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EndingRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EndingRules&&(identical(other.nearZeroMoneyMaxRupiah, _this.nearZeroMoneyMaxRupiah) || other.nearZeroMoneyMaxRupiah == _this.nearZeroMoneyMaxRupiah)&&(identical(other.debtLimitRupiah, _this.debtLimitRupiah) || other.debtLimitRupiah == _this.debtLimitRupiah)&&(identical(other.badDebtOverdueDays, _this.badDebtOverdueDays) || other.badDebtOverdueDays == _this.badDebtOverdueDays)&&(identical(other.tuningNotes, _this.tuningNotes) || other.tuningNotes == _this.tuningNotes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EndingRules;
  return Object.hash(runtimeType,_this.nearZeroMoneyMaxRupiah,_this.debtLimitRupiah,_this.badDebtOverdueDays,_this.tuningNotes);
}

@override
String toString() {
  final _this = this as EndingRules;
  return 'EndingRules(nearZeroMoneyMaxRupiah: ${_this.nearZeroMoneyMaxRupiah}, debtLimitRupiah: ${_this.debtLimitRupiah}, badDebtOverdueDays: ${_this.badDebtOverdueDays}, tuningNotes: ${_this.tuningNotes})';
}


}

/// @nodoc
abstract mixin class $EndingRulesCopyWith<$Res>  {
  factory $EndingRulesCopyWith(EndingRules value, $Res Function(EndingRules) _then) = _$EndingRulesCopyWithImpl;
@useResult
$Res call({
 int nearZeroMoneyMaxRupiah, int debtLimitRupiah, int badDebtOverdueDays, String? tuningNotes
});




}
/// @nodoc
class _$EndingRulesCopyWithImpl<$Res>
    implements $EndingRulesCopyWith<$Res> {
  _$EndingRulesCopyWithImpl(this._self, this._then);

  final EndingRules _self;
  final $Res Function(EndingRules) _then;

/// Create a copy of EndingRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nearZeroMoneyMaxRupiah = null,Object? debtLimitRupiah = null,Object? badDebtOverdueDays = null,Object? tuningNotes = freezed,}) {
  return _then(EndingRules(
nearZeroMoneyMaxRupiah: null == nearZeroMoneyMaxRupiah ? _self.nearZeroMoneyMaxRupiah : nearZeroMoneyMaxRupiah // ignore: cast_nullable_to_non_nullable
as int,debtLimitRupiah: null == debtLimitRupiah ? _self.debtLimitRupiah : debtLimitRupiah // ignore: cast_nullable_to_non_nullable
as int,badDebtOverdueDays: null == badDebtOverdueDays ? _self.badDebtOverdueDays : badDebtOverdueDays // ignore: cast_nullable_to_non_nullable
as int,tuningNotes: freezed == tuningNotes ? _self.tuningNotes : tuningNotes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EndingRules].
extension EndingRulesPatterns on EndingRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EndingRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EndingRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EndingRules value)  $default,){
final _that = this;
switch (_that) {
case _EndingRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EndingRules value)?  $default,){
final _that = this;
switch (_that) {
case _EndingRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int nearZeroMoneyMaxRupiah,  int debtLimitRupiah,  int badDebtOverdueDays,  String? tuningNotes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EndingRules() when $default != null:
return $default(_that.nearZeroMoneyMaxRupiah,_that.debtLimitRupiah,_that.badDebtOverdueDays,_that.tuningNotes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int nearZeroMoneyMaxRupiah,  int debtLimitRupiah,  int badDebtOverdueDays,  String? tuningNotes)  $default,) {final _that = this;
switch (_that) {
case _EndingRules():
return $default(_that.nearZeroMoneyMaxRupiah,_that.debtLimitRupiah,_that.badDebtOverdueDays,_that.tuningNotes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int nearZeroMoneyMaxRupiah,  int debtLimitRupiah,  int badDebtOverdueDays,  String? tuningNotes)?  $default,) {final _that = this;
switch (_that) {
case _EndingRules() when $default != null:
return $default(_that.nearZeroMoneyMaxRupiah,_that.debtLimitRupiah,_that.badDebtOverdueDays,_that.tuningNotes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EndingRules implements EndingRules {
  const _EndingRules({required this.nearZeroMoneyMaxRupiah, required this.debtLimitRupiah, required this.badDebtOverdueDays, this.tuningNotes});
  factory _EndingRules.fromJson(Map<String, dynamic> json) => _$EndingRulesFromJson(json);

@override final  int nearZeroMoneyMaxRupiah;
@override final  int debtLimitRupiah;
@override final  int badDebtOverdueDays;
@override final  String? tuningNotes;

/// Create a copy of EndingRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EndingRulesCopyWith<_EndingRules> get copyWith => __$EndingRulesCopyWithImpl<_EndingRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EndingRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EndingRules&&(identical(other.nearZeroMoneyMaxRupiah, nearZeroMoneyMaxRupiah) || other.nearZeroMoneyMaxRupiah == nearZeroMoneyMaxRupiah)&&(identical(other.debtLimitRupiah, debtLimitRupiah) || other.debtLimitRupiah == debtLimitRupiah)&&(identical(other.badDebtOverdueDays, badDebtOverdueDays) || other.badDebtOverdueDays == badDebtOverdueDays)&&(identical(other.tuningNotes, tuningNotes) || other.tuningNotes == tuningNotes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,nearZeroMoneyMaxRupiah,debtLimitRupiah,badDebtOverdueDays,tuningNotes);
}

@override
String toString() {
    return 'EndingRules(nearZeroMoneyMaxRupiah: $nearZeroMoneyMaxRupiah, debtLimitRupiah: $debtLimitRupiah, badDebtOverdueDays: $badDebtOverdueDays, tuningNotes: $tuningNotes)';
}


}

/// @nodoc
abstract mixin class _$EndingRulesCopyWith<$Res> implements $EndingRulesCopyWith<$Res> {
  factory _$EndingRulesCopyWith(_EndingRules value, $Res Function(_EndingRules) _then) = __$EndingRulesCopyWithImpl;
@override @useResult
$Res call({
 int nearZeroMoneyMaxRupiah, int debtLimitRupiah, int badDebtOverdueDays, String? tuningNotes
});




}
/// @nodoc
class __$EndingRulesCopyWithImpl<$Res>
    implements _$EndingRulesCopyWith<$Res> {
  __$EndingRulesCopyWithImpl(this._self, this._then);

  final _EndingRules _self;
  final $Res Function(_EndingRules) _then;

/// Create a copy of EndingRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nearZeroMoneyMaxRupiah = null,Object? debtLimitRupiah = null,Object? badDebtOverdueDays = null,Object? tuningNotes = freezed,}) {
  return _then(_EndingRules(
nearZeroMoneyMaxRupiah: null == nearZeroMoneyMaxRupiah ? _self.nearZeroMoneyMaxRupiah : nearZeroMoneyMaxRupiah // ignore: cast_nullable_to_non_nullable
as int,debtLimitRupiah: null == debtLimitRupiah ? _self.debtLimitRupiah : debtLimitRupiah // ignore: cast_nullable_to_non_nullable
as int,badDebtOverdueDays: null == badDebtOverdueDays ? _self.badDebtOverdueDays : badDebtOverdueDays // ignore: cast_nullable_to_non_nullable
as int,tuningNotes: freezed == tuningNotes ? _self.tuningNotes : tuningNotes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
