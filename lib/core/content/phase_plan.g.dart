// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'phase_plan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PhasePlan _$PhasePlanFromJson(Map<String, dynamic> json) => $checkedCreate('_PhasePlan', json, (
  $checkedConvert,
) {
  $checkKeys(json, allowedKeys: const ['slots', 'min_random_cards', 'max_random_cards']);
  final val = _PhasePlan(
    slots: $checkedConvert(
      'slots',
      (v) =>
          (v as List<dynamic>?)
              ?.map((e) => CardSlot.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <CardSlot>[],
    ),
    minRandomCards: $checkedConvert('min_random_cards', (v) => (v as num?)?.toInt() ?? 0),
    maxRandomCards: $checkedConvert('max_random_cards', (v) => (v as num?)?.toInt() ?? 0),
  );
  return val;
}, fieldKeyMap: const {'minRandomCards': 'min_random_cards', 'maxRandomCards': 'max_random_cards'});

Map<String, dynamic> _$PhasePlanToJson(_PhasePlan instance) => <String, dynamic>{
  'slots': instance.slots.map((e) => e.toJson()).toList(),
  'min_random_cards': instance.minRandomCards,
  'max_random_cards': instance.maxRandomCards,
};
