// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GameSettings {

 TextSizeOption get textSize; bool get isSoundOn; bool get isVibrationOn; bool get isCityMoving; bool get unlockAllLevels;
/// Create a copy of GameSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameSettingsCopyWith<GameSettings> get copyWith => _$GameSettingsCopyWithImpl<GameSettings>(this as GameSettings, _$identity);

  /// Serializes this GameSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GameSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameSettings&&(identical(other.textSize, _this.textSize) || other.textSize == _this.textSize)&&(identical(other.isSoundOn, _this.isSoundOn) || other.isSoundOn == _this.isSoundOn)&&(identical(other.isVibrationOn, _this.isVibrationOn) || other.isVibrationOn == _this.isVibrationOn)&&(identical(other.isCityMoving, _this.isCityMoving) || other.isCityMoving == _this.isCityMoving)&&(identical(other.unlockAllLevels, _this.unlockAllLevels) || other.unlockAllLevels == _this.unlockAllLevels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GameSettings;
  return Object.hash(runtimeType,_this.textSize,_this.isSoundOn,_this.isVibrationOn,_this.isCityMoving,_this.unlockAllLevels);
}

@override
String toString() {
  final _this = this as GameSettings;
  return 'GameSettings(textSize: ${_this.textSize}, isSoundOn: ${_this.isSoundOn}, isVibrationOn: ${_this.isVibrationOn}, isCityMoving: ${_this.isCityMoving}, unlockAllLevels: ${_this.unlockAllLevels})';
}


}

/// @nodoc
abstract mixin class $GameSettingsCopyWith<$Res>  {
  factory $GameSettingsCopyWith(GameSettings value, $Res Function(GameSettings) _then) = _$GameSettingsCopyWithImpl;
@useResult
$Res call({
 TextSizeOption textSize, bool isSoundOn, bool isVibrationOn, bool isCityMoving, bool unlockAllLevels
});




}
/// @nodoc
class _$GameSettingsCopyWithImpl<$Res>
    implements $GameSettingsCopyWith<$Res> {
  _$GameSettingsCopyWithImpl(this._self, this._then);

  final GameSettings _self;
  final $Res Function(GameSettings) _then;

/// Create a copy of GameSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? textSize = null,Object? isSoundOn = null,Object? isVibrationOn = null,Object? isCityMoving = null,Object? unlockAllLevels = null,}) {
  return _then(GameSettings(
textSize: null == textSize ? _self.textSize : textSize // ignore: cast_nullable_to_non_nullable
as TextSizeOption,isSoundOn: null == isSoundOn ? _self.isSoundOn : isSoundOn // ignore: cast_nullable_to_non_nullable
as bool,isVibrationOn: null == isVibrationOn ? _self.isVibrationOn : isVibrationOn // ignore: cast_nullable_to_non_nullable
as bool,isCityMoving: null == isCityMoving ? _self.isCityMoving : isCityMoving // ignore: cast_nullable_to_non_nullable
as bool,unlockAllLevels: null == unlockAllLevels ? _self.unlockAllLevels : unlockAllLevels // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [GameSettings].
extension GameSettingsPatterns on GameSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameSettings value)  $default,){
final _that = this;
switch (_that) {
case _GameSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameSettings value)?  $default,){
final _that = this;
switch (_that) {
case _GameSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TextSizeOption textSize,  bool isSoundOn,  bool isVibrationOn,  bool isCityMoving,  bool unlockAllLevels)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameSettings() when $default != null:
return $default(_that.textSize,_that.isSoundOn,_that.isVibrationOn,_that.isCityMoving,_that.unlockAllLevels);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TextSizeOption textSize,  bool isSoundOn,  bool isVibrationOn,  bool isCityMoving,  bool unlockAllLevels)  $default,) {final _that = this;
switch (_that) {
case _GameSettings():
return $default(_that.textSize,_that.isSoundOn,_that.isVibrationOn,_that.isCityMoving,_that.unlockAllLevels);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TextSizeOption textSize,  bool isSoundOn,  bool isVibrationOn,  bool isCityMoving,  bool unlockAllLevels)?  $default,) {final _that = this;
switch (_that) {
case _GameSettings() when $default != null:
return $default(_that.textSize,_that.isSoundOn,_that.isVibrationOn,_that.isCityMoving,_that.unlockAllLevels);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameSettings implements GameSettings {
  const _GameSettings({this.textSize = TextSizeOption.normal, this.isSoundOn = true, this.isVibrationOn = true, this.isCityMoving = true, this.unlockAllLevels = false});
  factory _GameSettings.fromJson(Map<String, dynamic> json) => _$GameSettingsFromJson(json);

@override@JsonKey() final  TextSizeOption textSize;
@override@JsonKey() final  bool isSoundOn;
@override@JsonKey() final  bool isVibrationOn;
@override@JsonKey() final  bool isCityMoving;
@override@JsonKey() final  bool unlockAllLevels;

/// Create a copy of GameSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameSettingsCopyWith<_GameSettings> get copyWith => __$GameSettingsCopyWithImpl<_GameSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameSettings&&(identical(other.textSize, textSize) || other.textSize == textSize)&&(identical(other.isSoundOn, isSoundOn) || other.isSoundOn == isSoundOn)&&(identical(other.isVibrationOn, isVibrationOn) || other.isVibrationOn == isVibrationOn)&&(identical(other.isCityMoving, isCityMoving) || other.isCityMoving == isCityMoving)&&(identical(other.unlockAllLevels, unlockAllLevels) || other.unlockAllLevels == unlockAllLevels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,textSize,isSoundOn,isVibrationOn,isCityMoving,unlockAllLevels);
}

@override
String toString() {
    return 'GameSettings(textSize: $textSize, isSoundOn: $isSoundOn, isVibrationOn: $isVibrationOn, isCityMoving: $isCityMoving, unlockAllLevels: $unlockAllLevels)';
}


}

/// @nodoc
abstract mixin class _$GameSettingsCopyWith<$Res> implements $GameSettingsCopyWith<$Res> {
  factory _$GameSettingsCopyWith(_GameSettings value, $Res Function(_GameSettings) _then) = __$GameSettingsCopyWithImpl;
@override @useResult
$Res call({
 TextSizeOption textSize, bool isSoundOn, bool isVibrationOn, bool isCityMoving, bool unlockAllLevels
});




}
/// @nodoc
class __$GameSettingsCopyWithImpl<$Res>
    implements _$GameSettingsCopyWith<$Res> {
  __$GameSettingsCopyWithImpl(this._self, this._then);

  final _GameSettings _self;
  final $Res Function(_GameSettings) _then;

/// Create a copy of GameSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? textSize = null,Object? isSoundOn = null,Object? isVibrationOn = null,Object? isCityMoving = null,Object? unlockAllLevels = null,}) {
  return _then(_GameSettings(
textSize: null == textSize ? _self.textSize : textSize // ignore: cast_nullable_to_non_nullable
as TextSizeOption,isSoundOn: null == isSoundOn ? _self.isSoundOn : isSoundOn // ignore: cast_nullable_to_non_nullable
as bool,isVibrationOn: null == isVibrationOn ? _self.isVibrationOn : isVibrationOn // ignore: cast_nullable_to_non_nullable
as bool,isCityMoving: null == isCityMoving ? _self.isCityMoving : isCityMoving // ignore: cast_nullable_to_non_nullable
as bool,unlockAllLevels: null == unlockAllLevels ? _self.unlockAllLevels : unlockAllLevels // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
