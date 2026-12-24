// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scheduled_follow_up.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ScheduledFollowUp _$ScheduledFollowUpFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ScheduledFollowUp', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['event_id', 'due_day']);
      final val = _ScheduledFollowUp(
        eventId: $checkedConvert('event_id', (v) => EventId.fromJson(v as String)),
        dueDay: $checkedConvert('due_day', (v) => (v as num).toInt()),
      );
      return val;
    }, fieldKeyMap: const {'eventId': 'event_id', 'dueDay': 'due_day'});

Map<String, dynamic> _$ScheduledFollowUpToJson(_ScheduledFollowUp instance) => <String, dynamic>{
  'event_id': instance.eventId.toJson(),
  'due_day': instance.dueDay,
};
