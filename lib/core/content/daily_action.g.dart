// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_action.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DailyAction _$DailyActionFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_DailyAction',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'id',
        'levels',
        'category',
        'label',
        'description',
        'conditions',
        'effects',
        'covers_routine_tomorrow',
        'save_to_goal_rupiah',
        'repays_debt_early',
      ],
    );
    final val = _DailyAction(
      id: $checkedConvert('id', (v) => DailyActionId.fromJson(v as String)),
      levels: $checkedConvert(
        'levels',
        (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
      ),
      category: $checkedConvert('category', (v) => $enumDecode(_$EventCategoryEnumMap, v)),
      label: $checkedConvert('label', (v) => v as String),
      description: $checkedConvert('description', (v) => v as String),
      conditions: $checkedConvert(
        'conditions',
        (v) => v == null
            ? const EventConditions()
            : EventConditions.fromJson(v as Map<String, dynamic>),
      ),
      effects: $checkedConvert(
        'effects',
        (v) => v == null ? const StatEffects() : StatEffects.fromJson(v as Map<String, dynamic>),
      ),
      coversRoutineTomorrow: $checkedConvert('covers_routine_tomorrow', (v) => v as String?),
      saveToGoalRupiah: $checkedConvert('save_to_goal_rupiah', (v) => (v as num?)?.toInt()),
      repaysDebtEarly: $checkedConvert('repays_debt_early', (v) => v as bool? ?? false),
    );
    return val;
  },
  fieldKeyMap: const {
    'coversRoutineTomorrow': 'covers_routine_tomorrow',
    'saveToGoalRupiah': 'save_to_goal_rupiah',
    'repaysDebtEarly': 'repays_debt_early',
  },
);

Map<String, dynamic> _$DailyActionToJson(_DailyAction instance) => <String, dynamic>{
  'id': instance.id.toJson(),
  'levels': instance.levels,
  'category': _$EventCategoryEnumMap[instance.category]!,
  'label': instance.label,
  'description': instance.description,
  'conditions': instance.conditions.toJson(),
  'effects': instance.effects.toJson(),
  'covers_routine_tomorrow': instance.coversRoutineTomorrow,
  'save_to_goal_rupiah': instance.saveToGoalRupiah,
  'repays_debt_early': instance.repaysDebtEarly,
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
