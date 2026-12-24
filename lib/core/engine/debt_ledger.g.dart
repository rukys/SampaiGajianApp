// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debt_ledger.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DebtLedger _$DebtLedgerFromJson(Map<String, dynamic> json) => $checkedCreate('_DebtLedger', json, (
  $checkedConvert,
) {
  $checkKeys(json, allowedKeys: const ['debts', 'next_debt_number']);
  final val = _DebtLedger(
    debts: $checkedConvert(
      'debts',
      (v) =>
          (v as List<dynamic>?)?.map((e) => Debt.fromJson(e as Map<String, dynamic>)).toList() ??
          const <Debt>[],
    ),
    nextDebtNumber: $checkedConvert('next_debt_number', (v) => (v as num?)?.toInt() ?? 1),
  );
  return val;
}, fieldKeyMap: const {'nextDebtNumber': 'next_debt_number'});

Map<String, dynamic> _$DebtLedgerToJson(_DebtLedger instance) => <String, dynamic>{
  'debts': instance.debts.map((e) => e.toJson()).toList(),
  'next_debt_number': instance.nextDebtNumber,
};
