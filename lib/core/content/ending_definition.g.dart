// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ending_definition.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EndingDefinition _$EndingDefinitionFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_EndingDefinition',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const ['type', 'stars', 'title', 'text', 'closing_line', 'hint', 'illustration'],
    );
    final val = _EndingDefinition(
      type: $checkedConvert('type', (v) => $enumDecode(_$EndingTypeEnumMap, v)),
      stars: $checkedConvert('stars', (v) => (v as num).toInt()),
      title: $checkedConvert('title', (v) => v as String),
      text: $checkedConvert('text', (v) => v as String),
      closingLine: $checkedConvert('closing_line', (v) => v as String),
      hint: $checkedConvert('hint', (v) => v as String),
      illustration: $checkedConvert('illustration', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {'closingLine': 'closing_line'},
);

Map<String, dynamic> _$EndingDefinitionToJson(_EndingDefinition instance) => <String, dynamic>{
  'type': _$EndingTypeEnumMap[instance.type]!,
  'stars': instance.stars,
  'title': instance.title,
  'text': instance.text,
  'closing_line': instance.closingLine,
  'hint': instance.hint,
  'illustration': instance.illustration,
};

const _$EndingTypeEnumMap = {
  EndingType.secure: 'secure',
  EndingType.gettingBy: 'getting_by',
  EndingType.inDebt: 'in_debt',
  EndingType.burnout: 'burnout',
  EndingType.estrangedFamily: 'estranged_family',
};
