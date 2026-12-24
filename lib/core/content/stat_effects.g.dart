// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stat_effects.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StatEffects _$StatEffectsFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_StatEffects', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const ['money', 'energy', 'mood', 'relationships', 'gambling_addiction'],
      );
      final val = _StatEffects(
        moneyRupiah: $checkedConvert('money', (v) => (v as num?)?.toInt() ?? 0),
        energy: $checkedConvert('energy', (v) => (v as num?)?.toInt() ?? 0),
        mood: $checkedConvert('mood', (v) => (v as num?)?.toInt() ?? 0),
        relationships: $checkedConvert('relationships', (v) => (v as num?)?.toInt() ?? 0),
        gamblingAddiction: $checkedConvert('gambling_addiction', (v) => (v as num?)?.toInt() ?? 0),
      );
      return val;
    }, fieldKeyMap: const {'moneyRupiah': 'money', 'gamblingAddiction': 'gambling_addiction'});

Map<String, dynamic> _$StatEffectsToJson(_StatEffects instance) => <String, dynamic>{
  'money': instance.moneyRupiah,
  'energy': instance.energy,
  'mood': instance.mood,
  'relationships': instance.relationships,
  'gambling_addiction': instance.gamblingAddiction,
};
