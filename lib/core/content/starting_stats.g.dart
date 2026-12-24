// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'starting_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StartingStats _$StartingStatsFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_StartingStats', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['money_rupiah', 'energy', 'mood', 'relationships']);
      final val = _StartingStats(
        moneyRupiah: $checkedConvert('money_rupiah', (v) => (v as num).toInt()),
        energy: $checkedConvert('energy', (v) => (v as num).toInt()),
        mood: $checkedConvert('mood', (v) => (v as num).toInt()),
        relationships: $checkedConvert('relationships', (v) => (v as num).toInt()),
      );
      return val;
    }, fieldKeyMap: const {'moneyRupiah': 'money_rupiah'});

Map<String, dynamic> _$StartingStatsToJson(_StartingStats instance) => <String, dynamic>{
  'money_rupiah': instance.moneyRupiah,
  'energy': instance.energy,
  'mood': instance.mood,
  'relationships': instance.relationships,
};
