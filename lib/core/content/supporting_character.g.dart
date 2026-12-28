// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supporting_character.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SupportingCharacter _$SupportingCharacterFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_SupportingCharacter', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['id', 'name', 'portrait']);
      final val = _SupportingCharacter(
        id: $checkedConvert('id', (v) => v as String),
        name: $checkedConvert('name', (v) => v as String),
        portrait: $checkedConvert('portrait', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$SupportingCharacterToJson(_SupportingCharacter instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name, 'portrait': instance.portrait};
