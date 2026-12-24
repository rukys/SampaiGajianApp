// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_conditions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EventConditions _$EventConditionsFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_EventConditions',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'min_day',
        'max_day',
        'requires_flags',
        'excludes_flags',
        'min_money_rupiah',
        'max_money_rupiah',
        'min_energy',
        'max_energy',
        'min_mood',
        'max_mood',
        'min_relationships',
        'max_relationships',
        'min_gambling_addiction',
        'min_credit_score',
        'max_occurrences',
      ],
    );
    final val = _EventConditions(
      minDay: $checkedConvert('min_day', (v) => (v as num?)?.toInt()),
      maxDay: $checkedConvert('max_day', (v) => (v as num?)?.toInt()),
      requiresFlags: $checkedConvert(
        'requires_flags',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
      ),
      excludesFlags: $checkedConvert(
        'excludes_flags',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
      ),
      minMoneyRupiah: $checkedConvert('min_money_rupiah', (v) => (v as num?)?.toInt()),
      maxMoneyRupiah: $checkedConvert('max_money_rupiah', (v) => (v as num?)?.toInt()),
      minEnergy: $checkedConvert('min_energy', (v) => (v as num?)?.toInt()),
      maxEnergy: $checkedConvert('max_energy', (v) => (v as num?)?.toInt()),
      minMood: $checkedConvert('min_mood', (v) => (v as num?)?.toInt()),
      maxMood: $checkedConvert('max_mood', (v) => (v as num?)?.toInt()),
      minRelationships: $checkedConvert('min_relationships', (v) => (v as num?)?.toInt()),
      maxRelationships: $checkedConvert('max_relationships', (v) => (v as num?)?.toInt()),
      minGamblingAddiction: $checkedConvert('min_gambling_addiction', (v) => (v as num?)?.toInt()),
      minCreditScore: $checkedConvert('min_credit_score', (v) => (v as num?)?.toInt()),
      maxOccurrences: $checkedConvert('max_occurrences', (v) => (v as num?)?.toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'minDay': 'min_day',
    'maxDay': 'max_day',
    'requiresFlags': 'requires_flags',
    'excludesFlags': 'excludes_flags',
    'minMoneyRupiah': 'min_money_rupiah',
    'maxMoneyRupiah': 'max_money_rupiah',
    'minEnergy': 'min_energy',
    'maxEnergy': 'max_energy',
    'minMood': 'min_mood',
    'maxMood': 'max_mood',
    'minRelationships': 'min_relationships',
    'maxRelationships': 'max_relationships',
    'minGamblingAddiction': 'min_gambling_addiction',
    'minCreditScore': 'min_credit_score',
    'maxOccurrences': 'max_occurrences',
  },
);

Map<String, dynamic> _$EventConditionsToJson(_EventConditions instance) => <String, dynamic>{
  'min_day': instance.minDay,
  'max_day': instance.maxDay,
  'requires_flags': instance.requiresFlags,
  'excludes_flags': instance.excludesFlags,
  'min_money_rupiah': instance.minMoneyRupiah,
  'max_money_rupiah': instance.maxMoneyRupiah,
  'min_energy': instance.minEnergy,
  'max_energy': instance.maxEnergy,
  'min_mood': instance.minMood,
  'max_mood': instance.maxMood,
  'min_relationships': instance.minRelationships,
  'max_relationships': instance.maxRelationships,
  'min_gambling_addiction': instance.minGamblingAddiction,
  'min_credit_score': instance.minCreditScore,
  'max_occurrences': instance.maxOccurrences,
};
