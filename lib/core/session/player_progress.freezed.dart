// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'player_progress.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlayerProgress {

 Map<String, int> get bestStarsByLevelId; List<String> get finishedLevelIds; List<EndingType> get seenEndings; List<String> get reachedGoalLevelIds; String? get lastPlayedLevelId; bool get hasSeenGuide; List<String> get seenUnlockLevelIds; Map<String, String> get characterNamesByLevelId; List<DailyChallengeResult> get dailyChallengeResults;
/// Create a copy of PlayerProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayerProgressCopyWith<PlayerProgress> get copyWith => _$PlayerProgressCopyWithImpl<PlayerProgress>(this as PlayerProgress, _$identity);

  /// Serializes this PlayerProgress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlayerProgress;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayerProgress&&const DeepCollectionEquality().equals(other.bestStarsByLevelId, _this.bestStarsByLevelId)&&const DeepCollectionEquality().equals(other.finishedLevelIds, _this.finishedLevelIds)&&const DeepCollectionEquality().equals(other.seenEndings, _this.seenEndings)&&const DeepCollectionEquality().equals(other.reachedGoalLevelIds, _this.reachedGoalLevelIds)&&(identical(other.lastPlayedLevelId, _this.lastPlayedLevelId) || other.lastPlayedLevelId == _this.lastPlayedLevelId)&&(identical(other.hasSeenGuide, _this.hasSeenGuide) || other.hasSeenGuide == _this.hasSeenGuide)&&const DeepCollectionEquality().equals(other.seenUnlockLevelIds, _this.seenUnlockLevelIds)&&const DeepCollectionEquality().equals(other.characterNamesByLevelId, _this.characterNamesByLevelId)&&const DeepCollectionEquality().equals(other.dailyChallengeResults, _this.dailyChallengeResults));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlayerProgress;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.bestStarsByLevelId),const DeepCollectionEquality().hash(_this.finishedLevelIds),const DeepCollectionEquality().hash(_this.seenEndings),const DeepCollectionEquality().hash(_this.reachedGoalLevelIds),_this.lastPlayedLevelId,_this.hasSeenGuide,const DeepCollectionEquality().hash(_this.seenUnlockLevelIds),const DeepCollectionEquality().hash(_this.characterNamesByLevelId),const DeepCollectionEquality().hash(_this.dailyChallengeResults));
}

@override
String toString() {
  final _this = this as PlayerProgress;
  return 'PlayerProgress(bestStarsByLevelId: ${_this.bestStarsByLevelId}, finishedLevelIds: ${_this.finishedLevelIds}, seenEndings: ${_this.seenEndings}, reachedGoalLevelIds: ${_this.reachedGoalLevelIds}, lastPlayedLevelId: ${_this.lastPlayedLevelId}, hasSeenGuide: ${_this.hasSeenGuide}, seenUnlockLevelIds: ${_this.seenUnlockLevelIds}, characterNamesByLevelId: ${_this.characterNamesByLevelId}, dailyChallengeResults: ${_this.dailyChallengeResults})';
}


}

/// @nodoc
abstract mixin class $PlayerProgressCopyWith<$Res>  {
  factory $PlayerProgressCopyWith(PlayerProgress value, $Res Function(PlayerProgress) _then) = _$PlayerProgressCopyWithImpl;
@useResult
$Res call({
 Map<String, int> bestStarsByLevelId, List<String> finishedLevelIds, List<EndingType> seenEndings, List<String> reachedGoalLevelIds, String? lastPlayedLevelId, bool hasSeenGuide, List<String> seenUnlockLevelIds, Map<String, String> characterNamesByLevelId, List<DailyChallengeResult> dailyChallengeResults
});




}
/// @nodoc
class _$PlayerProgressCopyWithImpl<$Res>
    implements $PlayerProgressCopyWith<$Res> {
  _$PlayerProgressCopyWithImpl(this._self, this._then);

  final PlayerProgress _self;
  final $Res Function(PlayerProgress) _then;

/// Create a copy of PlayerProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bestStarsByLevelId = null,Object? finishedLevelIds = null,Object? seenEndings = null,Object? reachedGoalLevelIds = null,Object? lastPlayedLevelId = freezed,Object? hasSeenGuide = null,Object? seenUnlockLevelIds = null,Object? characterNamesByLevelId = null,Object? dailyChallengeResults = null,}) {
  return _then(PlayerProgress(
bestStarsByLevelId: null == bestStarsByLevelId ? _self.bestStarsByLevelId : bestStarsByLevelId // ignore: cast_nullable_to_non_nullable
as Map<String, int>,finishedLevelIds: null == finishedLevelIds ? _self.finishedLevelIds : finishedLevelIds // ignore: cast_nullable_to_non_nullable
as List<String>,seenEndings: null == seenEndings ? _self.seenEndings : seenEndings // ignore: cast_nullable_to_non_nullable
as List<EndingType>,reachedGoalLevelIds: null == reachedGoalLevelIds ? _self.reachedGoalLevelIds : reachedGoalLevelIds // ignore: cast_nullable_to_non_nullable
as List<String>,lastPlayedLevelId: freezed == lastPlayedLevelId ? _self.lastPlayedLevelId : lastPlayedLevelId // ignore: cast_nullable_to_non_nullable
as String?,hasSeenGuide: null == hasSeenGuide ? _self.hasSeenGuide : hasSeenGuide // ignore: cast_nullable_to_non_nullable
as bool,seenUnlockLevelIds: null == seenUnlockLevelIds ? _self.seenUnlockLevelIds : seenUnlockLevelIds // ignore: cast_nullable_to_non_nullable
as List<String>,characterNamesByLevelId: null == characterNamesByLevelId ? _self.characterNamesByLevelId : characterNamesByLevelId // ignore: cast_nullable_to_non_nullable
as Map<String, String>,dailyChallengeResults: null == dailyChallengeResults ? _self.dailyChallengeResults : dailyChallengeResults // ignore: cast_nullable_to_non_nullable
as List<DailyChallengeResult>,
  ));
}

}


/// Adds pattern-matching-related methods to [PlayerProgress].
extension PlayerProgressPatterns on PlayerProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlayerProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlayerProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlayerProgress value)  $default,){
final _that = this;
switch (_that) {
case _PlayerProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlayerProgress value)?  $default,){
final _that = this;
switch (_that) {
case _PlayerProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, int> bestStarsByLevelId,  List<String> finishedLevelIds,  List<EndingType> seenEndings,  List<String> reachedGoalLevelIds,  String? lastPlayedLevelId,  bool hasSeenGuide,  List<String> seenUnlockLevelIds,  Map<String, String> characterNamesByLevelId,  List<DailyChallengeResult> dailyChallengeResults)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayerProgress() when $default != null:
return $default(_that.bestStarsByLevelId,_that.finishedLevelIds,_that.seenEndings,_that.reachedGoalLevelIds,_that.lastPlayedLevelId,_that.hasSeenGuide,_that.seenUnlockLevelIds,_that.characterNamesByLevelId,_that.dailyChallengeResults);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, int> bestStarsByLevelId,  List<String> finishedLevelIds,  List<EndingType> seenEndings,  List<String> reachedGoalLevelIds,  String? lastPlayedLevelId,  bool hasSeenGuide,  List<String> seenUnlockLevelIds,  Map<String, String> characterNamesByLevelId,  List<DailyChallengeResult> dailyChallengeResults)  $default,) {final _that = this;
switch (_that) {
case _PlayerProgress():
return $default(_that.bestStarsByLevelId,_that.finishedLevelIds,_that.seenEndings,_that.reachedGoalLevelIds,_that.lastPlayedLevelId,_that.hasSeenGuide,_that.seenUnlockLevelIds,_that.characterNamesByLevelId,_that.dailyChallengeResults);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, int> bestStarsByLevelId,  List<String> finishedLevelIds,  List<EndingType> seenEndings,  List<String> reachedGoalLevelIds,  String? lastPlayedLevelId,  bool hasSeenGuide,  List<String> seenUnlockLevelIds,  Map<String, String> characterNamesByLevelId,  List<DailyChallengeResult> dailyChallengeResults)?  $default,) {final _that = this;
switch (_that) {
case _PlayerProgress() when $default != null:
return $default(_that.bestStarsByLevelId,_that.finishedLevelIds,_that.seenEndings,_that.reachedGoalLevelIds,_that.lastPlayedLevelId,_that.hasSeenGuide,_that.seenUnlockLevelIds,_that.characterNamesByLevelId,_that.dailyChallengeResults);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlayerProgress extends PlayerProgress {
  const _PlayerProgress({ Map<String, int> bestStarsByLevelId = const <String, int>{},  List<String> finishedLevelIds = const <String>[],  List<EndingType> seenEndings = const <EndingType>[],  List<String> reachedGoalLevelIds = const <String>[], this.lastPlayedLevelId, this.hasSeenGuide = false,  List<String> seenUnlockLevelIds = const <String>[],  Map<String, String> characterNamesByLevelId = const <String, String>{},  List<DailyChallengeResult> dailyChallengeResults = const <DailyChallengeResult>[]}): _bestStarsByLevelId = bestStarsByLevelId,_finishedLevelIds = finishedLevelIds,_seenEndings = seenEndings,_reachedGoalLevelIds = reachedGoalLevelIds,_seenUnlockLevelIds = seenUnlockLevelIds,_characterNamesByLevelId = characterNamesByLevelId,_dailyChallengeResults = dailyChallengeResults,super._();
  factory _PlayerProgress.fromJson(Map<String, dynamic> json) => _$PlayerProgressFromJson(json);

 final  Map<String, int> _bestStarsByLevelId;
@override@JsonKey() Map<String, int> get bestStarsByLevelId {
  if (_bestStarsByLevelId is EqualUnmodifiableMapView) return _bestStarsByLevelId;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_bestStarsByLevelId);
}

 final  List<String> _finishedLevelIds;
@override@JsonKey() List<String> get finishedLevelIds {
  if (_finishedLevelIds is EqualUnmodifiableListView) return _finishedLevelIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_finishedLevelIds);
}

 final  List<EndingType> _seenEndings;
@override@JsonKey() List<EndingType> get seenEndings {
  if (_seenEndings is EqualUnmodifiableListView) return _seenEndings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_seenEndings);
}

 final  List<String> _reachedGoalLevelIds;
@override@JsonKey() List<String> get reachedGoalLevelIds {
  if (_reachedGoalLevelIds is EqualUnmodifiableListView) return _reachedGoalLevelIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reachedGoalLevelIds);
}

@override final  String? lastPlayedLevelId;
@override@JsonKey() final  bool hasSeenGuide;
 final  List<String> _seenUnlockLevelIds;
@override@JsonKey() List<String> get seenUnlockLevelIds {
  if (_seenUnlockLevelIds is EqualUnmodifiableListView) return _seenUnlockLevelIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_seenUnlockLevelIds);
}

 final  Map<String, String> _characterNamesByLevelId;
@override@JsonKey() Map<String, String> get characterNamesByLevelId {
  if (_characterNamesByLevelId is EqualUnmodifiableMapView) return _characterNamesByLevelId;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_characterNamesByLevelId);
}

 final  List<DailyChallengeResult> _dailyChallengeResults;
@override@JsonKey() List<DailyChallengeResult> get dailyChallengeResults {
  if (_dailyChallengeResults is EqualUnmodifiableListView) return _dailyChallengeResults;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dailyChallengeResults);
}


/// Create a copy of PlayerProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayerProgressCopyWith<_PlayerProgress> get copyWith => __$PlayerProgressCopyWithImpl<_PlayerProgress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlayerProgressToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayerProgress&&const DeepCollectionEquality().equals(other.bestStarsByLevelId, _bestStarsByLevelId)&&const DeepCollectionEquality().equals(other.finishedLevelIds, _finishedLevelIds)&&const DeepCollectionEquality().equals(other.seenEndings, _seenEndings)&&const DeepCollectionEquality().equals(other.reachedGoalLevelIds, _reachedGoalLevelIds)&&(identical(other.lastPlayedLevelId, lastPlayedLevelId) || other.lastPlayedLevelId == lastPlayedLevelId)&&(identical(other.hasSeenGuide, hasSeenGuide) || other.hasSeenGuide == hasSeenGuide)&&const DeepCollectionEquality().equals(other.seenUnlockLevelIds, _seenUnlockLevelIds)&&const DeepCollectionEquality().equals(other.characterNamesByLevelId, _characterNamesByLevelId)&&const DeepCollectionEquality().equals(other.dailyChallengeResults, _dailyChallengeResults));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_bestStarsByLevelId),const DeepCollectionEquality().hash(_finishedLevelIds),const DeepCollectionEquality().hash(_seenEndings),const DeepCollectionEquality().hash(_reachedGoalLevelIds),lastPlayedLevelId,hasSeenGuide,const DeepCollectionEquality().hash(_seenUnlockLevelIds),const DeepCollectionEquality().hash(_characterNamesByLevelId),const DeepCollectionEquality().hash(_dailyChallengeResults));
}

@override
String toString() {
    return 'PlayerProgress(bestStarsByLevelId: $bestStarsByLevelId, finishedLevelIds: $finishedLevelIds, seenEndings: $seenEndings, reachedGoalLevelIds: $reachedGoalLevelIds, lastPlayedLevelId: $lastPlayedLevelId, hasSeenGuide: $hasSeenGuide, seenUnlockLevelIds: $seenUnlockLevelIds, characterNamesByLevelId: $characterNamesByLevelId, dailyChallengeResults: $dailyChallengeResults)';
}


}

/// @nodoc
abstract mixin class _$PlayerProgressCopyWith<$Res> implements $PlayerProgressCopyWith<$Res> {
  factory _$PlayerProgressCopyWith(_PlayerProgress value, $Res Function(_PlayerProgress) _then) = __$PlayerProgressCopyWithImpl;
@override @useResult
$Res call({
 Map<String, int> bestStarsByLevelId, List<String> finishedLevelIds, List<EndingType> seenEndings, List<String> reachedGoalLevelIds, String? lastPlayedLevelId, bool hasSeenGuide, List<String> seenUnlockLevelIds, Map<String, String> characterNamesByLevelId, List<DailyChallengeResult> dailyChallengeResults
});




}
/// @nodoc
class __$PlayerProgressCopyWithImpl<$Res>
    implements _$PlayerProgressCopyWith<$Res> {
  __$PlayerProgressCopyWithImpl(this._self, this._then);

  final _PlayerProgress _self;
  final $Res Function(_PlayerProgress) _then;

/// Create a copy of PlayerProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bestStarsByLevelId = null,Object? finishedLevelIds = null,Object? seenEndings = null,Object? reachedGoalLevelIds = null,Object? lastPlayedLevelId = freezed,Object? hasSeenGuide = null,Object? seenUnlockLevelIds = null,Object? characterNamesByLevelId = null,Object? dailyChallengeResults = null,}) {
  return _then(_PlayerProgress(
bestStarsByLevelId: null == bestStarsByLevelId ? _self._bestStarsByLevelId : bestStarsByLevelId // ignore: cast_nullable_to_non_nullable
as Map<String, int>,finishedLevelIds: null == finishedLevelIds ? _self._finishedLevelIds : finishedLevelIds // ignore: cast_nullable_to_non_nullable
as List<String>,seenEndings: null == seenEndings ? _self._seenEndings : seenEndings // ignore: cast_nullable_to_non_nullable
as List<EndingType>,reachedGoalLevelIds: null == reachedGoalLevelIds ? _self._reachedGoalLevelIds : reachedGoalLevelIds // ignore: cast_nullable_to_non_nullable
as List<String>,lastPlayedLevelId: freezed == lastPlayedLevelId ? _self.lastPlayedLevelId : lastPlayedLevelId // ignore: cast_nullable_to_non_nullable
as String?,hasSeenGuide: null == hasSeenGuide ? _self.hasSeenGuide : hasSeenGuide // ignore: cast_nullable_to_non_nullable
as bool,seenUnlockLevelIds: null == seenUnlockLevelIds ? _self._seenUnlockLevelIds : seenUnlockLevelIds // ignore: cast_nullable_to_non_nullable
as List<String>,characterNamesByLevelId: null == characterNamesByLevelId ? _self._characterNamesByLevelId : characterNamesByLevelId // ignore: cast_nullable_to_non_nullable
as Map<String, String>,dailyChallengeResults: null == dailyChallengeResults ? _self._dailyChallengeResults : dailyChallengeResults // ignore: cast_nullable_to_non_nullable
as List<DailyChallengeResult>,
  ));
}


}

// dart format on
