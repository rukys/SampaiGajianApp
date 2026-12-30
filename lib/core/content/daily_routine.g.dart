// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_routine.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DailyRoutine _$DailyRoutineFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_DailyRoutine', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const ['id', 'category', 'label', 'effects', 'effects_when_broke'],
      );
      final val = _DailyRoutine(
        id: $checkedConvert('id', (v) => v as String),
        category: $checkedConvert('category', (v) => $enumDecode(_$EventCategoryEnumMap, v)),
        label: $checkedConvert('label', (v) => v as String),
        effects: $checkedConvert(
          'effects',
          (v) => v == null ? const StatEffects() : StatEffects.fromJson(v as Map<String, dynamic>),
        ),
        effectsWhenBroke: $checkedConvert(
          'effects_when_broke',
          (v) => v == null ? const StatEffects() : StatEffects.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    }, fieldKeyMap: const {'effectsWhenBroke': 'effects_when_broke'});

Map<String, dynamic> _$DailyRoutineToJson(_DailyRoutine instance) => <String, dynamic>{
  'id': instance.id,
  'category': _$EventCategoryEnumMap[instance.category]!,
  'label': instance.label,
  'effects': instance.effects.toJson(),
  'effects_when_broke': instance.effectsWhenBroke.toJson(),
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
