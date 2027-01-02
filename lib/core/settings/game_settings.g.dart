// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GameSettings _$GameSettingsFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_GameSettings',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'text_size',
        'is_sound_on',
        'is_vibration_on',
        'is_city_moving',
        'unlock_all_levels',
      ],
    );
    final val = _GameSettings(
      textSize: $checkedConvert(
        'text_size',
        (v) => $enumDecodeNullable(_$TextSizeOptionEnumMap, v) ?? TextSizeOption.normal,
      ),
      isSoundOn: $checkedConvert('is_sound_on', (v) => v as bool? ?? true),
      isVibrationOn: $checkedConvert('is_vibration_on', (v) => v as bool? ?? true),
      isCityMoving: $checkedConvert('is_city_moving', (v) => v as bool? ?? true),
      unlockAllLevels: $checkedConvert('unlock_all_levels', (v) => v as bool? ?? false),
    );
    return val;
  },
  fieldKeyMap: const {
    'textSize': 'text_size',
    'isSoundOn': 'is_sound_on',
    'isVibrationOn': 'is_vibration_on',
    'isCityMoving': 'is_city_moving',
    'unlockAllLevels': 'unlock_all_levels',
  },
);

Map<String, dynamic> _$GameSettingsToJson(_GameSettings instance) => <String, dynamic>{
  'text_size': _$TextSizeOptionEnumMap[instance.textSize]!,
  'is_sound_on': instance.isSoundOn,
  'is_vibration_on': instance.isVibrationOn,
  'is_city_moving': instance.isCityMoving,
  'unlock_all_levels': instance.unlockAllLevels,
};

const _$TextSizeOptionEnumMap = {
  TextSizeOption.small: 'small',
  TextSizeOption.normal: 'normal',
  TextSizeOption.large: 'large',
};
