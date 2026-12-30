// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'personal_goal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PersonalGoal {

 int get level; EventCategory get category; String get title; String get reason; String get reachedText; String get missedText; int get priceRupiah; StatEffects get reward; String? get illustration;
/// Create a copy of PersonalGoal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonalGoalCopyWith<PersonalGoal> get copyWith => _$PersonalGoalCopyWithImpl<PersonalGoal>(this as PersonalGoal, _$identity);

  /// Serializes this PersonalGoal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PersonalGoal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalGoal&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.reachedText, _this.reachedText) || other.reachedText == _this.reachedText)&&(identical(other.missedText, _this.missedText) || other.missedText == _this.missedText)&&(identical(other.priceRupiah, _this.priceRupiah) || other.priceRupiah == _this.priceRupiah)&&(identical(other.reward, _this.reward) || other.reward == _this.reward)&&(identical(other.illustration, _this.illustration) || other.illustration == _this.illustration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PersonalGoal;
  return Object.hash(runtimeType,_this.level,_this.category,_this.title,_this.reason,_this.reachedText,_this.missedText,_this.priceRupiah,_this.reward,_this.illustration);
}

@override
String toString() {
  final _this = this as PersonalGoal;
  return 'PersonalGoal(level: ${_this.level}, category: ${_this.category}, title: ${_this.title}, reason: ${_this.reason}, reachedText: ${_this.reachedText}, missedText: ${_this.missedText}, priceRupiah: ${_this.priceRupiah}, reward: ${_this.reward}, illustration: ${_this.illustration})';
}


}

/// @nodoc
abstract mixin class $PersonalGoalCopyWith<$Res>  {
  factory $PersonalGoalCopyWith(PersonalGoal value, $Res Function(PersonalGoal) _then) = _$PersonalGoalCopyWithImpl;
@useResult
$Res call({
 int level, EventCategory category, String title, String reason, String reachedText, String missedText, int priceRupiah, StatEffects reward, String? illustration
});


$StatEffectsCopyWith<$Res> get reward;

}
/// @nodoc
class _$PersonalGoalCopyWithImpl<$Res>
    implements $PersonalGoalCopyWith<$Res> {
  _$PersonalGoalCopyWithImpl(this._self, this._then);

  final PersonalGoal _self;
  final $Res Function(PersonalGoal) _then;

/// Create a copy of PersonalGoal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? level = null,Object? category = null,Object? title = null,Object? reason = null,Object? reachedText = null,Object? missedText = null,Object? priceRupiah = null,Object? reward = null,Object? illustration = freezed,}) {
  return _then(PersonalGoal(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as EventCategory,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,reachedText: null == reachedText ? _self.reachedText : reachedText // ignore: cast_nullable_to_non_nullable
as String,missedText: null == missedText ? _self.missedText : missedText // ignore: cast_nullable_to_non_nullable
as String,priceRupiah: null == priceRupiah ? _self.priceRupiah : priceRupiah // ignore: cast_nullable_to_non_nullable
as int,reward: null == reward ? _self.reward : reward // ignore: cast_nullable_to_non_nullable
as StatEffects,illustration: freezed == illustration ? _self.illustration : illustration // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of PersonalGoal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatEffectsCopyWith<$Res> get reward {
  
  return $StatEffectsCopyWith<$Res>(_self.reward, (value) {
    return _then(_self.copyWith(reward: value));
  });
}
}


/// Adds pattern-matching-related methods to [PersonalGoal].
extension PersonalGoalPatterns on PersonalGoal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PersonalGoal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PersonalGoal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PersonalGoal value)  $default,){
final _that = this;
switch (_that) {
case _PersonalGoal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PersonalGoal value)?  $default,){
final _that = this;
switch (_that) {
case _PersonalGoal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int level,  EventCategory category,  String title,  String reason,  String reachedText,  String missedText,  int priceRupiah,  StatEffects reward,  String? illustration)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PersonalGoal() when $default != null:
return $default(_that.level,_that.category,_that.title,_that.reason,_that.reachedText,_that.missedText,_that.priceRupiah,_that.reward,_that.illustration);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int level,  EventCategory category,  String title,  String reason,  String reachedText,  String missedText,  int priceRupiah,  StatEffects reward,  String? illustration)  $default,) {final _that = this;
switch (_that) {
case _PersonalGoal():
return $default(_that.level,_that.category,_that.title,_that.reason,_that.reachedText,_that.missedText,_that.priceRupiah,_that.reward,_that.illustration);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int level,  EventCategory category,  String title,  String reason,  String reachedText,  String missedText,  int priceRupiah,  StatEffects reward,  String? illustration)?  $default,) {final _that = this;
switch (_that) {
case _PersonalGoal() when $default != null:
return $default(_that.level,_that.category,_that.title,_that.reason,_that.reachedText,_that.missedText,_that.priceRupiah,_that.reward,_that.illustration);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PersonalGoal implements PersonalGoal {
  const _PersonalGoal({required this.level, required this.category, required this.title, required this.reason, required this.reachedText, required this.missedText, required this.priceRupiah, this.reward = const StatEffects(), this.illustration});
  factory _PersonalGoal.fromJson(Map<String, dynamic> json) => _$PersonalGoalFromJson(json);

@override final  int level;
@override final  EventCategory category;
@override final  String title;
@override final  String reason;
@override final  String reachedText;
@override final  String missedText;
@override final  int priceRupiah;
@override@JsonKey() final  StatEffects reward;
@override final  String? illustration;

/// Create a copy of PersonalGoal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PersonalGoalCopyWith<_PersonalGoal> get copyWith => __$PersonalGoalCopyWithImpl<_PersonalGoal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PersonalGoalToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PersonalGoal&&(identical(other.level, level) || other.level == level)&&(identical(other.category, category) || other.category == category)&&(identical(other.title, title) || other.title == title)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.reachedText, reachedText) || other.reachedText == reachedText)&&(identical(other.missedText, missedText) || other.missedText == missedText)&&(identical(other.priceRupiah, priceRupiah) || other.priceRupiah == priceRupiah)&&(identical(other.reward, reward) || other.reward == reward)&&(identical(other.illustration, illustration) || other.illustration == illustration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,level,category,title,reason,reachedText,missedText,priceRupiah,reward,illustration);
}

@override
String toString() {
    return 'PersonalGoal(level: $level, category: $category, title: $title, reason: $reason, reachedText: $reachedText, missedText: $missedText, priceRupiah: $priceRupiah, reward: $reward, illustration: $illustration)';
}


}

/// @nodoc
abstract mixin class _$PersonalGoalCopyWith<$Res> implements $PersonalGoalCopyWith<$Res> {
  factory _$PersonalGoalCopyWith(_PersonalGoal value, $Res Function(_PersonalGoal) _then) = __$PersonalGoalCopyWithImpl;
@override @useResult
$Res call({
 int level, EventCategory category, String title, String reason, String reachedText, String missedText, int priceRupiah, StatEffects reward, String? illustration
});


@override $StatEffectsCopyWith<$Res> get reward;

}
/// @nodoc
class __$PersonalGoalCopyWithImpl<$Res>
    implements _$PersonalGoalCopyWith<$Res> {
  __$PersonalGoalCopyWithImpl(this._self, this._then);

  final _PersonalGoal _self;
  final $Res Function(_PersonalGoal) _then;

/// Create a copy of PersonalGoal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? level = null,Object? category = null,Object? title = null,Object? reason = null,Object? reachedText = null,Object? missedText = null,Object? priceRupiah = null,Object? reward = null,Object? illustration = freezed,}) {
  return _then(_PersonalGoal(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as EventCategory,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,reachedText: null == reachedText ? _self.reachedText : reachedText // ignore: cast_nullable_to_non_nullable
as String,missedText: null == missedText ? _self.missedText : missedText // ignore: cast_nullable_to_non_nullable
as String,priceRupiah: null == priceRupiah ? _self.priceRupiah : priceRupiah // ignore: cast_nullable_to_non_nullable
as int,reward: null == reward ? _self.reward : reward // ignore: cast_nullable_to_non_nullable
as StatEffects,illustration: freezed == illustration ? _self.illustration : illustration // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of PersonalGoal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatEffectsCopyWith<$Res> get reward {
  
  return $StatEffectsCopyWith<$Res>(_self.reward, (value) {
    return _then(_self.copyWith(reward: value));
  });
}
}

// dart format on
