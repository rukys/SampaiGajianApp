// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PlayerStats _$PlayerStatsFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_PlayerStats',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'money_rupiah',
        'energy',
        'mood',
        'relationships',
        'gambling_addiction',
        'credit_score',
      ],
    );
    final val = _PlayerStats(
      moneyRupiah: $checkedConvert('money_rupiah', (v) => (v as num).toInt()),
      energy: $checkedConvert('energy', (v) => (v as num).toInt()),
      mood: $checkedConvert('mood', (v) => (v as num).toInt()),
      relationships: $checkedConvert('relationships', (v) => (v as num).toInt()),
      gamblingAddiction: $checkedConvert('gambling_addiction', (v) => (v as num?)?.toInt() ?? 0),
      creditScore: $checkedConvert('credit_score', (v) => (v as num?)?.toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'moneyRupiah': 'money_rupiah',
    'gamblingAddiction': 'gambling_addiction',
    'creditScore': 'credit_score',
  },
);

Map<String, dynamic> _$PlayerStatsToJson(_PlayerStats instance) => <String, dynamic>{
  'money_rupiah': instance.moneyRupiah,
  'energy': instance.energy,
  'mood': instance.mood,
  'relationships': instance.relationships,
  'gambling_addiction': instance.gamblingAddiction,
  'credit_score': instance.creditScore,
};
