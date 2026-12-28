// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gambling_rules.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GamblingRules {

 int? get addictionPointsPerExtraWeight; List<GamblingOffer> get offers;
/// Create a copy of GamblingRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GamblingRulesCopyWith<GamblingRules> get copyWith => _$GamblingRulesCopyWithImpl<GamblingRules>(this as GamblingRules, _$identity);

  /// Serializes this GamblingRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GamblingRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GamblingRules&&(identical(other.addictionPointsPerExtraWeight, _this.addictionPointsPerExtraWeight) || other.addictionPointsPerExtraWeight == _this.addictionPointsPerExtraWeight)&&const DeepCollectionEquality().equals(other.offers, _this.offers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GamblingRules;
  return Object.hash(runtimeType,_this.addictionPointsPerExtraWeight,const DeepCollectionEquality().hash(_this.offers));
}

@override
String toString() {
  final _this = this as GamblingRules;
  return 'GamblingRules(addictionPointsPerExtraWeight: ${_this.addictionPointsPerExtraWeight}, offers: ${_this.offers})';
}


}

/// @nodoc
abstract mixin class $GamblingRulesCopyWith<$Res>  {
  factory $GamblingRulesCopyWith(GamblingRules value, $Res Function(GamblingRules) _then) = _$GamblingRulesCopyWithImpl;
@useResult
$Res call({
 int? addictionPointsPerExtraWeight, List<GamblingOffer> offers
});




}
/// @nodoc
class _$GamblingRulesCopyWithImpl<$Res>
    implements $GamblingRulesCopyWith<$Res> {
  _$GamblingRulesCopyWithImpl(this._self, this._then);

  final GamblingRules _self;
  final $Res Function(GamblingRules) _then;

/// Create a copy of GamblingRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? addictionPointsPerExtraWeight = freezed,Object? offers = null,}) {
  return _then(GamblingRules(
addictionPointsPerExtraWeight: freezed == addictionPointsPerExtraWeight ? _self.addictionPointsPerExtraWeight : addictionPointsPerExtraWeight // ignore: cast_nullable_to_non_nullable
as int?,offers: null == offers ? _self.offers : offers // ignore: cast_nullable_to_non_nullable
as List<GamblingOffer>,
  ));
}

}


/// Adds pattern-matching-related methods to [GamblingRules].
extension GamblingRulesPatterns on GamblingRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GamblingRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GamblingRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GamblingRules value)  $default,){
final _that = this;
switch (_that) {
case _GamblingRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GamblingRules value)?  $default,){
final _that = this;
switch (_that) {
case _GamblingRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? addictionPointsPerExtraWeight,  List<GamblingOffer> offers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GamblingRules() when $default != null:
return $default(_that.addictionPointsPerExtraWeight,_that.offers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? addictionPointsPerExtraWeight,  List<GamblingOffer> offers)  $default,) {final _that = this;
switch (_that) {
case _GamblingRules():
return $default(_that.addictionPointsPerExtraWeight,_that.offers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? addictionPointsPerExtraWeight,  List<GamblingOffer> offers)?  $default,) {final _that = this;
switch (_that) {
case _GamblingRules() when $default != null:
return $default(_that.addictionPointsPerExtraWeight,_that.offers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GamblingRules implements GamblingRules {
  const _GamblingRules({this.addictionPointsPerExtraWeight,  List<GamblingOffer> offers = const <GamblingOffer>[]}): _offers = offers;
  factory _GamblingRules.fromJson(Map<String, dynamic> json) => _$GamblingRulesFromJson(json);

@override final  int? addictionPointsPerExtraWeight;
 final  List<GamblingOffer> _offers;
@override@JsonKey() List<GamblingOffer> get offers {
  if (_offers is EqualUnmodifiableListView) return _offers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_offers);
}


/// Create a copy of GamblingRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GamblingRulesCopyWith<_GamblingRules> get copyWith => __$GamblingRulesCopyWithImpl<_GamblingRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GamblingRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GamblingRules&&(identical(other.addictionPointsPerExtraWeight, addictionPointsPerExtraWeight) || other.addictionPointsPerExtraWeight == addictionPointsPerExtraWeight)&&const DeepCollectionEquality().equals(other.offers, _offers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,addictionPointsPerExtraWeight,const DeepCollectionEquality().hash(_offers));
}

@override
String toString() {
    return 'GamblingRules(addictionPointsPerExtraWeight: $addictionPointsPerExtraWeight, offers: $offers)';
}


}

/// @nodoc
abstract mixin class _$GamblingRulesCopyWith<$Res> implements $GamblingRulesCopyWith<$Res> {
  factory _$GamblingRulesCopyWith(_GamblingRules value, $Res Function(_GamblingRules) _then) = __$GamblingRulesCopyWithImpl;
@override @useResult
$Res call({
 int? addictionPointsPerExtraWeight, List<GamblingOffer> offers
});




}
/// @nodoc
class __$GamblingRulesCopyWithImpl<$Res>
    implements _$GamblingRulesCopyWith<$Res> {
  __$GamblingRulesCopyWithImpl(this._self, this._then);

  final _GamblingRules _self;
  final $Res Function(_GamblingRules) _then;

/// Create a copy of GamblingRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? addictionPointsPerExtraWeight = freezed,Object? offers = null,}) {
  return _then(_GamblingRules(
addictionPointsPerExtraWeight: freezed == addictionPointsPerExtraWeight ? _self.addictionPointsPerExtraWeight : addictionPointsPerExtraWeight // ignore: cast_nullable_to_non_nullable
as int?,offers: null == offers ? _self._offers : offers // ignore: cast_nullable_to_non_nullable
as List<GamblingOffer>,
  ));
}


}

// dart format on
