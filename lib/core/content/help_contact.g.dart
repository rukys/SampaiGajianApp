// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'help_contact.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HelpContact _$HelpContactFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_HelpContact', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const ['id', 'name', 'description', 'contact', 'source_id', 'last_checked_on'],
      );
      final val = _HelpContact(
        id: $checkedConvert('id', (v) => v as String),
        name: $checkedConvert('name', (v) => v as String),
        description: $checkedConvert('description', (v) => v as String),
        contact: $checkedConvert('contact', (v) => v as String?),
        sourceId: $checkedConvert('source_id', (v) => SourceId.fromJson(v as String)),
        lastCheckedOn: $checkedConvert('last_checked_on', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'sourceId': 'source_id', 'lastCheckedOn': 'last_checked_on'});

Map<String, dynamic> _$HelpContactToJson(_HelpContact instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'contact': instance.contact,
  'source_id': instance.sourceId.toJson(),
  'last_checked_on': instance.lastCheckedOn,
};
