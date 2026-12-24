// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_slot.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CardSlot _$CardSlotFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_CardSlot', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['category', 'chance_percent']);
      final val = _CardSlot(
        category: $checkedConvert('category', (v) => $enumDecode(_$EventCategoryEnumMap, v)),
        chancePercent: $checkedConvert('chance_percent', (v) => (v as num?)?.toInt() ?? 100),
      );
      return val;
    }, fieldKeyMap: const {'chancePercent': 'chance_percent'});

Map<String, dynamic> _$CardSlotToJson(_CardSlot instance) => <String, dynamic>{
  'category': _$EventCategoryEnumMap[instance.category]!,
  'chance_percent': instance.chancePercent,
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
