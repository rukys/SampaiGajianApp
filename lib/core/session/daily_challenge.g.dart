// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_challenge.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChallengeDate _$ChallengeDateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ChallengeDate', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['year', 'month', 'day']);
      final val = _ChallengeDate(
        year: $checkedConvert('year', (v) => (v as num).toInt()),
        month: $checkedConvert('month', (v) => (v as num).toInt()),
        day: $checkedConvert('day', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$ChallengeDateToJson(_ChallengeDate instance) => <String, dynamic>{
  'year': instance.year,
  'month': instance.month,
  'day': instance.day,
};

_DailyChallengeResult _$DailyChallengeResultFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_DailyChallengeResult',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'date',
        'level_id',
        'stars',
        'final_money_rupiah',
        'outstanding_debt_rupiah',
      ],
    );
    final val = _DailyChallengeResult(
      date: $checkedConvert('date', (v) => ChallengeDate.fromJson(v as Map<String, dynamic>)),
      levelId: $checkedConvert('level_id', (v) => v as String),
      stars: $checkedConvert('stars', (v) => (v as num).toInt()),
      finalMoneyRupiah: $checkedConvert('final_money_rupiah', (v) => (v as num).toInt()),
      outstandingDebtRupiah: $checkedConvert('outstanding_debt_rupiah', (v) => (v as num).toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'levelId': 'level_id',
    'finalMoneyRupiah': 'final_money_rupiah',
    'outstandingDebtRupiah': 'outstanding_debt_rupiah',
  },
);

Map<String, dynamic> _$DailyChallengeResultToJson(_DailyChallengeResult instance) =>
    <String, dynamic>{
      'date': instance.date.toJson(),
      'level_id': instance.levelId,
      'stars': instance.stars,
      'final_money_rupiah': instance.finalMoneyRupiah,
      'outstanding_debt_rupiah': instance.outstandingDebtRupiah,
    };
