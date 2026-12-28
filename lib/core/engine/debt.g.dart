// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debt.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Debt _$DebtFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Debt',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'debt_number',
        'loan_product_id',
        'type',
        'lender_name',
        'principal_rupiah',
        'interest_rupiah',
        'late_fee_rupiah',
        'rate_per_million_per_day',
        'late_fee_rate_per_million_per_day',
        'taken_day',
        'due_day',
        'remaining_installments',
        'installment_interval_days',
        'has_missed_payment',
      ],
    );
    final val = _Debt(
      debtNumber: $checkedConvert('debt_number', (v) => (v as num).toInt()),
      loanProductId: $checkedConvert('loan_product_id', (v) => LoanProductId.fromJson(v as String)),
      type: $checkedConvert('type', (v) => $enumDecode(_$TemptationTypeEnumMap, v)),
      lenderName: $checkedConvert('lender_name', (v) => v as String),
      principalRupiah: $checkedConvert('principal_rupiah', (v) => (v as num).toInt()),
      interestRupiah: $checkedConvert('interest_rupiah', (v) => (v as num?)?.toInt() ?? 0),
      lateFeeRupiah: $checkedConvert('late_fee_rupiah', (v) => (v as num?)?.toInt() ?? 0),
      ratePerMillionPerDay: $checkedConvert('rate_per_million_per_day', (v) => (v as num).toInt()),
      lateFeeRatePerMillionPerDay: $checkedConvert(
        'late_fee_rate_per_million_per_day',
        (v) => (v as num).toInt(),
      ),
      takenDay: $checkedConvert('taken_day', (v) => (v as num).toInt()),
      dueDay: $checkedConvert('due_day', (v) => (v as num).toInt()),
      remainingInstallments: $checkedConvert(
        'remaining_installments',
        (v) => (v as num?)?.toInt() ?? 1,
      ),
      installmentIntervalDays: $checkedConvert(
        'installment_interval_days',
        (v) => (v as num?)?.toInt() ?? 0,
      ),
      hasMissedPayment: $checkedConvert('has_missed_payment', (v) => v as bool? ?? false),
    );
    return val;
  },
  fieldKeyMap: const {
    'debtNumber': 'debt_number',
    'loanProductId': 'loan_product_id',
    'lenderName': 'lender_name',
    'principalRupiah': 'principal_rupiah',
    'interestRupiah': 'interest_rupiah',
    'lateFeeRupiah': 'late_fee_rupiah',
    'ratePerMillionPerDay': 'rate_per_million_per_day',
    'lateFeeRatePerMillionPerDay': 'late_fee_rate_per_million_per_day',
    'takenDay': 'taken_day',
    'dueDay': 'due_day',
    'remainingInstallments': 'remaining_installments',
    'installmentIntervalDays': 'installment_interval_days',
    'hasMissedPayment': 'has_missed_payment',
  },
);

Map<String, dynamic> _$DebtToJson(_Debt instance) => <String, dynamic>{
  'debt_number': instance.debtNumber,
  'loan_product_id': instance.loanProductId.toJson(),
  'type': _$TemptationTypeEnumMap[instance.type]!,
  'lender_name': instance.lenderName,
  'principal_rupiah': instance.principalRupiah,
  'interest_rupiah': instance.interestRupiah,
  'late_fee_rupiah': instance.lateFeeRupiah,
  'rate_per_million_per_day': instance.ratePerMillionPerDay,
  'late_fee_rate_per_million_per_day': instance.lateFeeRatePerMillionPerDay,
  'taken_day': instance.takenDay,
  'due_day': instance.dueDay,
  'remaining_installments': instance.remainingInstallments,
  'installment_interval_days': instance.installmentIntervalDays,
  'has_missed_payment': instance.hasMissedPayment,
};

const _$TemptationTypeEnumMap = {
  TemptationType.legalOnlineLoan: 'legal_online_loan',
  TemptationType.illegalOnlineLoan: 'illegal_online_loan',
  TemptationType.payLater: 'pay_later',
  TemptationType.onlineGambling: 'online_gambling',
  TemptationType.investmentScam: 'investment_scam',
};
