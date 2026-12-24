// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ending_rules.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EndingRules _$EndingRulesFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_EndingRules',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'near_zero_money_max_rupiah',
        'debt_limit_rupiah',
        'bad_debt_overdue_days',
        'tuning_notes',
      ],
    );
    final val = _EndingRules(
      nearZeroMoneyMaxRupiah: $checkedConvert(
        'near_zero_money_max_rupiah',
        (v) => (v as num).toInt(),
      ),
      debtLimitRupiah: $checkedConvert('debt_limit_rupiah', (v) => (v as num).toInt()),
      badDebtOverdueDays: $checkedConvert('bad_debt_overdue_days', (v) => (v as num).toInt()),
      tuningNotes: $checkedConvert('tuning_notes', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'nearZeroMoneyMaxRupiah': 'near_zero_money_max_rupiah',
    'debtLimitRupiah': 'debt_limit_rupiah',
    'badDebtOverdueDays': 'bad_debt_overdue_days',
    'tuningNotes': 'tuning_notes',
  },
);

Map<String, dynamic> _$EndingRulesToJson(_EndingRules instance) => <String, dynamic>{
  'near_zero_money_max_rupiah': instance.nearZeroMoneyMaxRupiah,
  'debt_limit_rupiah': instance.debtLimitRupiah,
  'bad_debt_overdue_days': instance.badDebtOverdueDays,
  'tuning_notes': instance.tuningNotes,
};
