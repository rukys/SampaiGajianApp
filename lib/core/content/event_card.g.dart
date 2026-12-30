// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_card.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EventCard _$EventCardFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_EventCard',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'id',
        'levels',
        'category',
        'phase',
        'weight',
        'conditions',
        'follow_up_only',
        'npc_id',
        'illustration',
        'pack_id',
        'calendar_note',
        'title',
        'text',
        'choices',
      ],
    );
    final val = _EventCard(
      id: $checkedConvert('id', (v) => EventId.fromJson(v as String)),
      levels: $checkedConvert(
        'levels',
        (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
      ),
      category: $checkedConvert('category', (v) => $enumDecode(_$EventCategoryEnumMap, v)),
      phase: $checkedConvert('phase', (v) => $enumDecode(_$DayPhaseEnumMap, v)),
      weight: $checkedConvert('weight', (v) => (v as num).toInt()),
      conditions: $checkedConvert(
        'conditions',
        (v) => v == null
            ? const EventConditions()
            : EventConditions.fromJson(v as Map<String, dynamic>),
      ),
      followUpOnly: $checkedConvert('follow_up_only', (v) => v as bool? ?? false),
      npcId: $checkedConvert('npc_id', (v) => v as String?),
      illustration: $checkedConvert('illustration', (v) => v as String?),
      packId: $checkedConvert('pack_id', (v) => v as String?),
      calendarNote: $checkedConvert('calendar_note', (v) => v as String?),
      title: $checkedConvert('title', (v) => v as String),
      text: $checkedConvert('text', (v) => v as String),
      choices: $checkedConvert(
        'choices',
        (v) => (v as List<dynamic>).map((e) => Choice.fromJson(e as Map<String, dynamic>)).toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'followUpOnly': 'follow_up_only',
    'npcId': 'npc_id',
    'packId': 'pack_id',
    'calendarNote': 'calendar_note',
  },
);

Map<String, dynamic> _$EventCardToJson(_EventCard instance) => <String, dynamic>{
  'id': instance.id.toJson(),
  'levels': instance.levels,
  'category': _$EventCategoryEnumMap[instance.category]!,
  'phase': _$DayPhaseEnumMap[instance.phase]!,
  'weight': instance.weight,
  'conditions': instance.conditions.toJson(),
  'follow_up_only': instance.followUpOnly,
  'npc_id': instance.npcId,
  'illustration': instance.illustration,
  'pack_id': instance.packId,
  'calendar_note': instance.calendarNote,
  'title': instance.title,
  'text': instance.text,
  'choices': instance.choices.map((e) => e.toJson()).toList(),
};

const _$EventCategoryEnumMap = {
  EventCategory.food: 'food',
  EventCategory.transport: 'transport',
  EventCategory.housing: 'housing',
  EventCategory.family: 'family',
  EventCategory.social: 'social',
  EventCategory.work: 'work',
  EventCategory.health: 'health',
  EventCategory.shopping: 'shopping',
  EventCategory.temptation: 'temptation',
  EventCategory.debt: 'debt',
  EventCategory.gambling: 'gambling',
  EventCategory.investmentScam: 'investment_scam',
  EventCategory.other: 'other',
};

const _$DayPhaseEnumMap = {
  DayPhase.morning: 'morning',
  DayPhase.midday: 'midday',
  DayPhase.events: 'events',
  DayPhase.night: 'night',
};
