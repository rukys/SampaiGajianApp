// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'credit_score_rules.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreditScoreRules _$CreditScoreRulesFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_CreditScoreRules',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const ['starting_score', 'best_score', 'worst_score', 'late_payment_increase'],
    );
    final val = _CreditScoreRules(
      startingScore: $checkedConvert('starting_score', (v) => (v as num?)?.toInt() ?? 1),
      bestScore: $checkedConvert('best_score', (v) => (v as num?)?.toInt() ?? 1),
      worstScore: $checkedConvert('worst_score', (v) => (v as num?)?.toInt() ?? 5),
      latePaymentIncrease: $checkedConvert(
        'late_payment_increase',
        (v) => (v as num?)?.toInt() ?? 1,
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'startingScore': 'starting_score',
    'bestScore': 'best_score',
    'worstScore': 'worst_score',
    'latePaymentIncrease': 'late_payment_increase',
  },
);

Map<String, dynamic> _$CreditScoreRulesToJson(_CreditScoreRules instance) => <String, dynamic>{
  'starting_score': instance.startingScore,
  'best_score': instance.bestScore,
  'worst_score': instance.worstScore,
  'late_payment_increase': instance.latePaymentIncrease,
};
