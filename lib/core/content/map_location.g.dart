// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'map_location.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MapLocation _$MapLocationFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_MapLocation', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['level_number', 'name']);
      final val = _MapLocation(
        levelNumber: $checkedConvert('level_number', (v) => (v as num).toInt()),
        name: $checkedConvert('name', (v) => v as String),
      );
      return val;
    }, fieldKeyMap: const {'levelNumber': 'level_number'});

Map<String, dynamic> _$MapLocationToJson(_MapLocation instance) => <String, dynamic>{
  'level_number': instance.levelNumber,
  'name': instance.name,
};
