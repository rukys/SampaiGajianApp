// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'personal_goal.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PersonalGoal _$PersonalGoalFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_PersonalGoal',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'level',
        'category',
        'title',
        'reason',
        'reached_text',
        'missed_text',
        'price_rupiah',
        'reward',
        'illustration',
      ],
    );
    final val = _PersonalGoal(
      level: $checkedConvert('level', (v) => (v as num).toInt()),
      category: $checkedConvert('category', (v) => $enumDecode(_$EventCategoryEnumMap, v)),
      title: $checkedConvert('title', (v) => v as String),
      reason: $checkedConvert('reason', (v) => v as String),
      reachedText: $checkedConvert('reached_text', (v) => v as String),
      missedText: $checkedConvert('missed_text', (v) => v as String),
      priceRupiah: $checkedConvert('price_rupiah', (v) => (v as num).toInt()),
      reward: $checkedConvert(
        'reward',
        (v) => v == null ? const StatEffects() : StatEffects.fromJson(v as Map<String, dynamic>),
      ),
      illustration: $checkedConvert('illustration', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'reachedText': 'reached_text',
    'missedText': 'missed_text',
    'priceRupiah': 'price_rupiah',
  },
);

Map<String, dynamic> _$PersonalGoalToJson(_PersonalGoal instance) => <String, dynamic>{
  'level': instance.level,
  'category': _$EventCategoryEnumMap[instance.category]!,
  'title': instance.title,
  'reason': instance.reason,
  'reached_text': instance.reachedText,
  'missed_text': instance.missedText,
  'price_rupiah': instance.priceRupiah,
  'reward': instance.reward.toJson(),
  'illustration': instance.illustration,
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
