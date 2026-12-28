// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'city.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_City _$CityFromJson(Map<String, dynamic> json) => $checkedCreate('_City', json, ($checkedConvert) {
  $checkKeys(json, allowedKeys: const ['id', 'name', 'prices', 'locations', 'characters']);
  final val = _City(
    id: $checkedConvert('id', (v) => v as String),
    name: $checkedConvert('name', (v) => v as String),
    prices: $checkedConvert(
      'prices',
      (v) =>
          (v as List<dynamic>?)
              ?.map((e) => CityPrice.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <CityPrice>[],
    ),
    locations: $checkedConvert(
      'locations',
      (v) =>
          (v as List<dynamic>?)
              ?.map((e) => MapLocation.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <MapLocation>[],
    ),
    characters: $checkedConvert(
      'characters',
      (v) =>
          (v as List<dynamic>?)
              ?.map((e) => SupportingCharacter.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <SupportingCharacter>[],
    ),
  );
  return val;
});

Map<String, dynamic> _$CityToJson(_City instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'prices': instance.prices.map((e) => e.toJson()).toList(),
  'locations': instance.locations.map((e) => e.toJson()).toList(),
  'characters': instance.characters.map((e) => e.toJson()).toList(),
};
