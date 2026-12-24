// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'follow_up.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FollowUp _$FollowUpFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_FollowUp', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['event_id', 'after_days']);
      final val = _FollowUp(
        eventId: $checkedConvert('event_id', (v) => EventId.fromJson(v as String)),
        afterDays: $checkedConvert('after_days', (v) => (v as num).toInt()),
      );
      return val;
    }, fieldKeyMap: const {'eventId': 'event_id', 'afterDays': 'after_days'});

Map<String, dynamic> _$FollowUpToJson(_FollowUp instance) => <String, dynamic>{
  'event_id': instance.eventId.toJson(),
  'after_days': instance.afterDays,
};
