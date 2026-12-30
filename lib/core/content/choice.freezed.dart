// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'choice.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Choice {

 String get label; StatEffects get effects; List<String> get setFlags; List<String> get clearFlags; FollowUp? get followUp; LoanProductId? get takeLoan; GamblingOfferId? get placeBet; InvestmentSchemeId? get investIn; DailyRoutine? get setRoutine; EventCategory? get spendingCategory;
/// Create a copy of Choice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChoiceCopyWith<Choice> get copyWith => _$ChoiceCopyWithImpl<Choice>(this as Choice, _$identity);

  /// Serializes this Choice to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Choice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Choice&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.effects, _this.effects) || other.effects == _this.effects)&&const DeepCollectionEquality().equals(other.setFlags, _this.setFlags)&&const DeepCollectionEquality().equals(other.clearFlags, _this.clearFlags)&&(identical(other.followUp, _this.followUp) || other.followUp == _this.followUp)&&(identical(other.takeLoan, _this.takeLoan) || other.takeLoan == _this.takeLoan)&&(identical(other.placeBet, _this.placeBet) || other.placeBet == _this.placeBet)&&(identical(other.investIn, _this.investIn) || other.investIn == _this.investIn)&&(identical(other.setRoutine, _this.setRoutine) || other.setRoutine == _this.setRoutine)&&(identical(other.spendingCategory, _this.spendingCategory) || other.spendingCategory == _this.spendingCategory));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Choice;
  return Object.hash(runtimeType,_this.label,_this.effects,const DeepCollectionEquality().hash(_this.setFlags),const DeepCollectionEquality().hash(_this.clearFlags),_this.followUp,_this.takeLoan,_this.placeBet,_this.investIn,_this.setRoutine,_this.spendingCategory);
}

@override
String toString() {
  final _this = this as Choice;
  return 'Choice(label: ${_this.label}, effects: ${_this.effects}, setFlags: ${_this.setFlags}, clearFlags: ${_this.clearFlags}, followUp: ${_this.followUp}, takeLoan: ${_this.takeLoan}, placeBet: ${_this.placeBet}, investIn: ${_this.investIn}, setRoutine: ${_this.setRoutine}, spendingCategory: ${_this.spendingCategory})';
}


}

/// @nodoc
abstract mixin class $ChoiceCopyWith<$Res>  {
  factory $ChoiceCopyWith(Choice value, $Res Function(Choice) _then) = _$ChoiceCopyWithImpl;
@useResult
$Res call({
 String label, StatEffects effects, List<String> setFlags, List<String> clearFlags, FollowUp? followUp, LoanProductId? takeLoan, GamblingOfferId? placeBet, InvestmentSchemeId? investIn, DailyRoutine? setRoutine, EventCategory? spendingCategory
});


$StatEffectsCopyWith<$Res> get effects;$FollowUpCopyWith<$Res>? get followUp;$DailyRoutineCopyWith<$Res>? get setRoutine;

}
/// @nodoc
class _$ChoiceCopyWithImpl<$Res>
    implements $ChoiceCopyWith<$Res> {
  _$ChoiceCopyWithImpl(this._self, this._then);

  final Choice _self;
  final $Res Function(Choice) _then;

/// Create a copy of Choice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? effects = null,Object? setFlags = null,Object? clearFlags = null,Object? followUp = freezed,Object? takeLoan = freezed,Object? placeBet = freezed,Object? investIn = freezed,Object? setRoutine = freezed,Object? spendingCategory = freezed,}) {
  return _then(Choice(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,effects: null == effects ? _self.effects : effects // ignore: cast_nullable_to_non_nullable
as StatEffects,setFlags: null == setFlags ? _self.setFlags : setFlags // ignore: cast_nullable_to_non_nullable
as List<String>,clearFlags: null == clearFlags ? _self.clearFlags : clearFlags // ignore: cast_nullable_to_non_nullable
as List<String>,followUp: freezed == followUp ? _self.followUp : followUp // ignore: cast_nullable_to_non_nullable
as FollowUp?,takeLoan: freezed == takeLoan ? _self.takeLoan : takeLoan // ignore: cast_nullable_to_non_nullable
as LoanProductId?,placeBet: freezed == placeBet ? _self.placeBet : placeBet // ignore: cast_nullable_to_non_nullable
as GamblingOfferId?,investIn: freezed == investIn ? _self.investIn : investIn // ignore: cast_nullable_to_non_nullable
as InvestmentSchemeId?,setRoutine: freezed == setRoutine ? _self.setRoutine : setRoutine // ignore: cast_nullable_to_non_nullable
as DailyRoutine?,spendingCategory: freezed == spendingCategory ? _self.spendingCategory : spendingCategory // ignore: cast_nullable_to_non_nullable
as EventCategory?,
  ));
}
/// Create a copy of Choice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatEffectsCopyWith<$Res> get effects {
  
  return $StatEffectsCopyWith<$Res>(_self.effects, (value) {
    return _then(_self.copyWith(effects: value));
  });
}/// Create a copy of Choice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FollowUpCopyWith<$Res>? get followUp {
    if (_self.followUp == null) {
    return null;
  }

  return $FollowUpCopyWith<$Res>(_self.followUp!, (value) {
    return _then(_self.copyWith(followUp: value));
  });
}/// Create a copy of Choice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DailyRoutineCopyWith<$Res>? get setRoutine {
    if (_self.setRoutine == null) {
    return null;
  }

  return $DailyRoutineCopyWith<$Res>(_self.setRoutine!, (value) {
    return _then(_self.copyWith(setRoutine: value));
  });
}
}


/// Adds pattern-matching-related methods to [Choice].
extension ChoicePatterns on Choice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Choice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Choice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Choice value)  $default,){
final _that = this;
switch (_that) {
case _Choice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Choice value)?  $default,){
final _that = this;
switch (_that) {
case _Choice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  StatEffects effects,  List<String> setFlags,  List<String> clearFlags,  FollowUp? followUp,  LoanProductId? takeLoan,  GamblingOfferId? placeBet,  InvestmentSchemeId? investIn,  DailyRoutine? setRoutine,  EventCategory? spendingCategory)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Choice() when $default != null:
return $default(_that.label,_that.effects,_that.setFlags,_that.clearFlags,_that.followUp,_that.takeLoan,_that.placeBet,_that.investIn,_that.setRoutine,_that.spendingCategory);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  StatEffects effects,  List<String> setFlags,  List<String> clearFlags,  FollowUp? followUp,  LoanProductId? takeLoan,  GamblingOfferId? placeBet,  InvestmentSchemeId? investIn,  DailyRoutine? setRoutine,  EventCategory? spendingCategory)  $default,) {final _that = this;
switch (_that) {
case _Choice():
return $default(_that.label,_that.effects,_that.setFlags,_that.clearFlags,_that.followUp,_that.takeLoan,_that.placeBet,_that.investIn,_that.setRoutine,_that.spendingCategory);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  StatEffects effects,  List<String> setFlags,  List<String> clearFlags,  FollowUp? followUp,  LoanProductId? takeLoan,  GamblingOfferId? placeBet,  InvestmentSchemeId? investIn,  DailyRoutine? setRoutine,  EventCategory? spendingCategory)?  $default,) {final _that = this;
switch (_that) {
case _Choice() when $default != null:
return $default(_that.label,_that.effects,_that.setFlags,_that.clearFlags,_that.followUp,_that.takeLoan,_that.placeBet,_that.investIn,_that.setRoutine,_that.spendingCategory);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Choice implements Choice {
  const _Choice({required this.label, this.effects = const StatEffects(),  List<String> setFlags = const <String>[],  List<String> clearFlags = const <String>[], this.followUp, this.takeLoan, this.placeBet, this.investIn, this.setRoutine, this.spendingCategory}): _setFlags = setFlags,_clearFlags = clearFlags;
  factory _Choice.fromJson(Map<String, dynamic> json) => _$ChoiceFromJson(json);

@override final  String label;
@override@JsonKey() final  StatEffects effects;
 final  List<String> _setFlags;
@override@JsonKey() List<String> get setFlags {
  if (_setFlags is EqualUnmodifiableListView) return _setFlags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_setFlags);
}

 final  List<String> _clearFlags;
@override@JsonKey() List<String> get clearFlags {
  if (_clearFlags is EqualUnmodifiableListView) return _clearFlags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_clearFlags);
}

@override final  FollowUp? followUp;
@override final  LoanProductId? takeLoan;
@override final  GamblingOfferId? placeBet;
@override final  InvestmentSchemeId? investIn;
@override final  DailyRoutine? setRoutine;
@override final  EventCategory? spendingCategory;

/// Create a copy of Choice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChoiceCopyWith<_Choice> get copyWith => __$ChoiceCopyWithImpl<_Choice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChoiceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Choice&&(identical(other.label, label) || other.label == label)&&(identical(other.effects, effects) || other.effects == effects)&&const DeepCollectionEquality().equals(other.setFlags, _setFlags)&&const DeepCollectionEquality().equals(other.clearFlags, _clearFlags)&&(identical(other.followUp, followUp) || other.followUp == followUp)&&(identical(other.takeLoan, takeLoan) || other.takeLoan == takeLoan)&&(identical(other.placeBet, placeBet) || other.placeBet == placeBet)&&(identical(other.investIn, investIn) || other.investIn == investIn)&&(identical(other.setRoutine, setRoutine) || other.setRoutine == setRoutine)&&(identical(other.spendingCategory, spendingCategory) || other.spendingCategory == spendingCategory));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label,effects,const DeepCollectionEquality().hash(_setFlags),const DeepCollectionEquality().hash(_clearFlags),followUp,takeLoan,placeBet,investIn,setRoutine,spendingCategory);
}

@override
String toString() {
    return 'Choice(label: $label, effects: $effects, setFlags: $setFlags, clearFlags: $clearFlags, followUp: $followUp, takeLoan: $takeLoan, placeBet: $placeBet, investIn: $investIn, setRoutine: $setRoutine, spendingCategory: $spendingCategory)';
}


}

/// @nodoc
abstract mixin class _$ChoiceCopyWith<$Res> implements $ChoiceCopyWith<$Res> {
  factory _$ChoiceCopyWith(_Choice value, $Res Function(_Choice) _then) = __$ChoiceCopyWithImpl;
@override @useResult
$Res call({
 String label, StatEffects effects, List<String> setFlags, List<String> clearFlags, FollowUp? followUp, LoanProductId? takeLoan, GamblingOfferId? placeBet, InvestmentSchemeId? investIn, DailyRoutine? setRoutine, EventCategory? spendingCategory
});


@override $StatEffectsCopyWith<$Res> get effects;@override $FollowUpCopyWith<$Res>? get followUp;@override $DailyRoutineCopyWith<$Res>? get setRoutine;

}
/// @nodoc
class __$ChoiceCopyWithImpl<$Res>
    implements _$ChoiceCopyWith<$Res> {
  __$ChoiceCopyWithImpl(this._self, this._then);

  final _Choice _self;
  final $Res Function(_Choice) _then;

/// Create a copy of Choice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? effects = null,Object? setFlags = null,Object? clearFlags = null,Object? followUp = freezed,Object? takeLoan = freezed,Object? placeBet = freezed,Object? investIn = freezed,Object? setRoutine = freezed,Object? spendingCategory = freezed,}) {
  return _then(_Choice(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,effects: null == effects ? _self.effects : effects // ignore: cast_nullable_to_non_nullable
as StatEffects,setFlags: null == setFlags ? _self._setFlags : setFlags // ignore: cast_nullable_to_non_nullable
as List<String>,clearFlags: null == clearFlags ? _self._clearFlags : clearFlags // ignore: cast_nullable_to_non_nullable
as List<String>,followUp: freezed == followUp ? _self.followUp : followUp // ignore: cast_nullable_to_non_nullable
as FollowUp?,takeLoan: freezed == takeLoan ? _self.takeLoan : takeLoan // ignore: cast_nullable_to_non_nullable
as LoanProductId?,placeBet: freezed == placeBet ? _self.placeBet : placeBet // ignore: cast_nullable_to_non_nullable
as GamblingOfferId?,investIn: freezed == investIn ? _self.investIn : investIn // ignore: cast_nullable_to_non_nullable
as InvestmentSchemeId?,setRoutine: freezed == setRoutine ? _self.setRoutine : setRoutine // ignore: cast_nullable_to_non_nullable
as DailyRoutine?,spendingCategory: freezed == spendingCategory ? _self.spendingCategory : spendingCategory // ignore: cast_nullable_to_non_nullable
as EventCategory?,
  ));
}

/// Create a copy of Choice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatEffectsCopyWith<$Res> get effects {
  
  return $StatEffectsCopyWith<$Res>(_self.effects, (value) {
    return _then(_self.copyWith(effects: value));
  });
}/// Create a copy of Choice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FollowUpCopyWith<$Res>? get followUp {
    if (_self.followUp == null) {
    return null;
  }

  return $FollowUpCopyWith<$Res>(_self.followUp!, (value) {
    return _then(_self.copyWith(followUp: value));
  });
}/// Create a copy of Choice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DailyRoutineCopyWith<$Res>? get setRoutine {
    if (_self.setRoutine == null) {
    return null;
  }

  return $DailyRoutineCopyWith<$Res>(_self.setRoutine!, (value) {
    return _then(_self.copyWith(setRoutine: value));
  });
}
}

// dart format on
