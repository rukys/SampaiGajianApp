// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scheduled_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ScheduledEvent _$ScheduledEventFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_ScheduledEvent',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const ['event_id', 'alternative_event_ids', 'min_day', 'max_day'],
    );
    final val = _ScheduledEvent(
      eventId: $checkedConvert('event_id', (v) => EventId.fromJson(v as String)),
      alternativeEventIds: $checkedConvert(
        'alternative_event_ids',
        (v) =>
            (v as List<dynamic>?)?.map((e) => EventId.fromJson(e as String)).toList() ??
            const <EventId>[],
      ),
      minDay: $checkedConvert('min_day', (v) => (v as num).toInt()),
      maxDay: $checkedConvert('max_day', (v) => (v as num).toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'eventId': 'event_id',
    'alternativeEventIds': 'alternative_event_ids',
    'minDay': 'min_day',
    'maxDay': 'max_day',
  },
);

Map<String, dynamic> _$ScheduledEventToJson(_ScheduledEvent instance) => <String, dynamic>{
  'event_id': instance.eventId.toJson(),
  'alternative_event_ids': instance.alternativeEventIds.map((e) => e.toJson()).toList(),
  'min_day': instance.minDay,
  'max_day': instance.maxDay,
};
