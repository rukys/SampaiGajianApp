// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loan_product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoanProduct _$LoanProductFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_LoanProduct',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'id',
        'type',
        'lender_name',
        'principal_rupiah',
        'upfront_fee_rupiah',
        'interest_rate_per_million_per_day',
        'interest_rate_source_id',
        'late_fee_rate_per_million_per_day',
        'late_fee_rate_source_id',
        'tenor_days',
        'installment_count',
        'missed_payment_event_id',
      ],
    );
    final val = _LoanProduct(
      id: $checkedConvert('id', (v) => LoanProductId.fromJson(v as String)),
      type: $checkedConvert('type', (v) => $enumDecode(_$TemptationTypeEnumMap, v)),
      lenderName: $checkedConvert('lender_name', (v) => v as String),
      principalRupiah: $checkedConvert('principal_rupiah', (v) => (v as num).toInt()),
      upfrontFeeRupiah: $checkedConvert('upfront_fee_rupiah', (v) => (v as num?)?.toInt() ?? 0),
      interestRatePerMillionPerDay: $checkedConvert(
        'interest_rate_per_million_per_day',
        (v) => (v as num?)?.toInt(),
      ),
      interestRateSourceId: $checkedConvert(
        'interest_rate_source_id',
        (v) => v == null ? null : SourceId.fromJson(v as String),
      ),
      lateFeeRatePerMillionPerDay: $checkedConvert(
        'late_fee_rate_per_million_per_day',
        (v) => (v as num?)?.toInt(),
      ),
      lateFeeRateSourceId: $checkedConvert(
        'late_fee_rate_source_id',
        (v) => v == null ? null : SourceId.fromJson(v as String),
      ),
      tenorDays: $checkedConvert('tenor_days', (v) => (v as num).toInt()),
      installmentCount: $checkedConvert('installment_count', (v) => (v as num?)?.toInt() ?? 1),
      missedPaymentEventId: $checkedConvert(
        'missed_payment_event_id',
        (v) => v == null ? null : EventId.fromJson(v as String),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'lenderName': 'lender_name',
    'principalRupiah': 'principal_rupiah',
    'upfrontFeeRupiah': 'upfront_fee_rupiah',
    'interestRatePerMillionPerDay': 'interest_rate_per_million_per_day',
    'interestRateSourceId': 'interest_rate_source_id',
    'lateFeeRatePerMillionPerDay': 'late_fee_rate_per_million_per_day',
    'lateFeeRateSourceId': 'late_fee_rate_source_id',
    'tenorDays': 'tenor_days',
    'installmentCount': 'installment_count',
    'missedPaymentEventId': 'missed_payment_event_id',
  },
);

Map<String, dynamic> _$LoanProductToJson(_LoanProduct instance) => <String, dynamic>{
  'id': instance.id.toJson(),
  'type': _$TemptationTypeEnumMap[instance.type]!,
  'lender_name': instance.lenderName,
  'principal_rupiah': instance.principalRupiah,
  'upfront_fee_rupiah': instance.upfrontFeeRupiah,
  'interest_rate_per_million_per_day': instance.interestRatePerMillionPerDay,
  'interest_rate_source_id': instance.interestRateSourceId?.toJson(),
  'late_fee_rate_per_million_per_day': instance.lateFeeRatePerMillionPerDay,
  'late_fee_rate_source_id': instance.lateFeeRateSourceId?.toJson(),
  'tenor_days': instance.tenorDays,
  'installment_count': instance.installmentCount,
  'missed_payment_event_id': instance.missedPaymentEventId?.toJson(),
};

const _$TemptationTypeEnumMap = {
  TemptationType.legalOnlineLoan: 'legal_online_loan',
  TemptationType.illegalOnlineLoan: 'illegal_online_loan',
  TemptationType.payLater: 'pay_later',
  TemptationType.onlineGambling: 'online_gambling',
  TemptationType.investmentScam: 'investment_scam',
};
