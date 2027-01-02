// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'run_save.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RunSave {

 int get schemaVersion; int get contentFingerprint; int get seed; GameState get state; List<RunLogEntry> get logEntries; ChallengeDate? get challengeDate;
/// Create a copy of RunSave
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RunSaveCopyWith<RunSave> get copyWith => _$RunSaveCopyWithImpl<RunSave>(this as RunSave, _$identity);

  /// Serializes this RunSave to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RunSave;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RunSave&&(identical(other.schemaVersion, _this.schemaVersion) || other.schemaVersion == _this.schemaVersion)&&(identical(other.contentFingerprint, _this.contentFingerprint) || other.contentFingerprint == _this.contentFingerprint)&&(identical(other.seed, _this.seed) || other.seed == _this.seed)&&(identical(other.state, _this.state) || other.state == _this.state)&&const DeepCollectionEquality().equals(other.logEntries, _this.logEntries)&&(identical(other.challengeDate, _this.challengeDate) || other.challengeDate == _this.challengeDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RunSave;
  return Object.hash(runtimeType,_this.schemaVersion,_this.contentFingerprint,_this.seed,_this.state,const DeepCollectionEquality().hash(_this.logEntries),_this.challengeDate);
}

@override
String toString() {
  final _this = this as RunSave;
  return 'RunSave(schemaVersion: ${_this.schemaVersion}, contentFingerprint: ${_this.contentFingerprint}, seed: ${_this.seed}, state: ${_this.state}, logEntries: ${_this.logEntries}, challengeDate: ${_this.challengeDate})';
}


}

/// @nodoc
abstract mixin class $RunSaveCopyWith<$Res>  {
  factory $RunSaveCopyWith(RunSave value, $Res Function(RunSave) _then) = _$RunSaveCopyWithImpl;
@useResult
$Res call({
 int schemaVersion, int contentFingerprint, int seed, GameState state, List<RunLogEntry> logEntries, ChallengeDate? challengeDate
});


$GameStateCopyWith<$Res> get state;$ChallengeDateCopyWith<$Res>? get challengeDate;

}
/// @nodoc
class _$RunSaveCopyWithImpl<$Res>
    implements $RunSaveCopyWith<$Res> {
  _$RunSaveCopyWithImpl(this._self, this._then);

  final RunSave _self;
  final $Res Function(RunSave) _then;

/// Create a copy of RunSave
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemaVersion = null,Object? contentFingerprint = null,Object? seed = null,Object? state = null,Object? logEntries = null,Object? challengeDate = freezed,}) {
  return _then(RunSave(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,contentFingerprint: null == contentFingerprint ? _self.contentFingerprint : contentFingerprint // ignore: cast_nullable_to_non_nullable
as int,seed: null == seed ? _self.seed : seed // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as GameState,logEntries: null == logEntries ? _self.logEntries : logEntries // ignore: cast_nullable_to_non_nullable
as List<RunLogEntry>,challengeDate: freezed == challengeDate ? _self.challengeDate : challengeDate // ignore: cast_nullable_to_non_nullable
as ChallengeDate?,
  ));
}
/// Create a copy of RunSave
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameStateCopyWith<$Res> get state {
  
  return $GameStateCopyWith<$Res>(_self.state, (value) {
    return _then(_self.copyWith(state: value));
  });
}/// Create a copy of RunSave
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChallengeDateCopyWith<$Res>? get challengeDate {
    if (_self.challengeDate == null) {
    return null;
  }

  return $ChallengeDateCopyWith<$Res>(_self.challengeDate!, (value) {
    return _then(_self.copyWith(challengeDate: value));
  });
}
}


/// Adds pattern-matching-related methods to [RunSave].
extension RunSavePatterns on RunSave {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RunSave value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RunSave() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RunSave value)  $default,){
final _that = this;
switch (_that) {
case _RunSave():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RunSave value)?  $default,){
final _that = this;
switch (_that) {
case _RunSave() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int schemaVersion,  int contentFingerprint,  int seed,  GameState state,  List<RunLogEntry> logEntries,  ChallengeDate? challengeDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RunSave() when $default != null:
return $default(_that.schemaVersion,_that.contentFingerprint,_that.seed,_that.state,_that.logEntries,_that.challengeDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int schemaVersion,  int contentFingerprint,  int seed,  GameState state,  List<RunLogEntry> logEntries,  ChallengeDate? challengeDate)  $default,) {final _that = this;
switch (_that) {
case _RunSave():
return $default(_that.schemaVersion,_that.contentFingerprint,_that.seed,_that.state,_that.logEntries,_that.challengeDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int schemaVersion,  int contentFingerprint,  int seed,  GameState state,  List<RunLogEntry> logEntries,  ChallengeDate? challengeDate)?  $default,) {final _that = this;
switch (_that) {
case _RunSave() when $default != null:
return $default(_that.schemaVersion,_that.contentFingerprint,_that.seed,_that.state,_that.logEntries,_that.challengeDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RunSave implements RunSave {
  const _RunSave({required this.schemaVersion, required this.contentFingerprint, required this.seed, required this.state, required  List<RunLogEntry> logEntries, this.challengeDate}): _logEntries = logEntries;
  factory _RunSave.fromJson(Map<String, dynamic> json) => _$RunSaveFromJson(json);

@override final  int schemaVersion;
@override final  int contentFingerprint;
@override final  int seed;
@override final  GameState state;
 final  List<RunLogEntry> _logEntries;
@override List<RunLogEntry> get logEntries {
  if (_logEntries is EqualUnmodifiableListView) return _logEntries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_logEntries);
}

@override final  ChallengeDate? challengeDate;

/// Create a copy of RunSave
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RunSaveCopyWith<_RunSave> get copyWith => __$RunSaveCopyWithImpl<_RunSave>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RunSaveToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RunSave&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.contentFingerprint, contentFingerprint) || other.contentFingerprint == contentFingerprint)&&(identical(other.seed, seed) || other.seed == seed)&&(identical(other.state, state) || other.state == state)&&const DeepCollectionEquality().equals(other.logEntries, _logEntries)&&(identical(other.challengeDate, challengeDate) || other.challengeDate == challengeDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schemaVersion,contentFingerprint,seed,state,const DeepCollectionEquality().hash(_logEntries),challengeDate);
}

@override
String toString() {
    return 'RunSave(schemaVersion: $schemaVersion, contentFingerprint: $contentFingerprint, seed: $seed, state: $state, logEntries: $logEntries, challengeDate: $challengeDate)';
}


}

/// @nodoc
abstract mixin class _$RunSaveCopyWith<$Res> implements $RunSaveCopyWith<$Res> {
  factory _$RunSaveCopyWith(_RunSave value, $Res Function(_RunSave) _then) = __$RunSaveCopyWithImpl;
@override @useResult
$Res call({
 int schemaVersion, int contentFingerprint, int seed, GameState state, List<RunLogEntry> logEntries, ChallengeDate? challengeDate
});


@override $GameStateCopyWith<$Res> get state;@override $ChallengeDateCopyWith<$Res>? get challengeDate;

}
/// @nodoc
class __$RunSaveCopyWithImpl<$Res>
    implements _$RunSaveCopyWith<$Res> {
  __$RunSaveCopyWithImpl(this._self, this._then);

  final _RunSave _self;
  final $Res Function(_RunSave) _then;

/// Create a copy of RunSave
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemaVersion = null,Object? contentFingerprint = null,Object? seed = null,Object? state = null,Object? logEntries = null,Object? challengeDate = freezed,}) {
  return _then(_RunSave(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,contentFingerprint: null == contentFingerprint ? _self.contentFingerprint : contentFingerprint // ignore: cast_nullable_to_non_nullable
as int,seed: null == seed ? _self.seed : seed // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as GameState,logEntries: null == logEntries ? _self._logEntries : logEntries // ignore: cast_nullable_to_non_nullable
as List<RunLogEntry>,challengeDate: freezed == challengeDate ? _self.challengeDate : challengeDate // ignore: cast_nullable_to_non_nullable
as ChallengeDate?,
  ));
}

/// Create a copy of RunSave
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameStateCopyWith<$Res> get state {
  
  return $GameStateCopyWith<$Res>(_self.state, (value) {
    return _then(_self.copyWith(state: value));
  });
}/// Create a copy of RunSave
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChallengeDateCopyWith<$Res>? get challengeDate {
    if (_self.challengeDate == null) {
    return null;
  }

  return $ChallengeDateCopyWith<$Res>(_self.challengeDate!, (value) {
    return _then(_self.copyWith(challengeDate: value));
  });
}
}

// dart format on
