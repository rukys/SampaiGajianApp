// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reference_source.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReferenceSource _$ReferenceSourceFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_ReferenceSource',
  json,
  ($checkedConvert) {
    $checkKeys(json, allowedKeys: const ['id', 'title', 'publisher', 'year', 'note', 'is_fiction']);
    final val = _ReferenceSource(
      id: $checkedConvert('id', (v) => SourceId.fromJson(v as String)),
      title: $checkedConvert('title', (v) => v as String),
      publisher: $checkedConvert('publisher', (v) => v as String),
      year: $checkedConvert('year', (v) => (v as num).toInt()),
      note: $checkedConvert('note', (v) => v as String?),
      isFiction: $checkedConvert('is_fiction', (v) => v as bool? ?? false),
    );
    return val;
  },
  fieldKeyMap: const {'isFiction': 'is_fiction'},
);

Map<String, dynamic> _$ReferenceSourceToJson(_ReferenceSource instance) => <String, dynamic>{
  'id': instance.id.toJson(),
  'title': instance.title,
  'publisher': instance.publisher,
  'year': instance.year,
  'note': instance.note,
  'is_fiction': instance.isFiction,
};
