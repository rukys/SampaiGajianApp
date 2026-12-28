// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'investment_scheme.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InvestmentScheme _$InvestmentSchemeFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_InvestmentScheme',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'id',
        'name',
        'deposit_rupiah',
        'shown_profit_percent',
        'profit_shown_after_days',
        'collapse_after_days',
      ],
    );
    final val = _InvestmentScheme(
      id: $checkedConvert('id', (v) => InvestmentSchemeId.fromJson(v as String)),
      name: $checkedConvert('name', (v) => v as String),
      depositRupiah: $checkedConvert('deposit_rupiah', (v) => (v as num).toInt()),
      shownProfitPercent: $checkedConvert('shown_profit_percent', (v) => (v as num).toInt()),
      profitShownAfterDays: $checkedConvert('profit_shown_after_days', (v) => (v as num).toInt()),
      collapseAfterDays: $checkedConvert('collapse_after_days', (v) => (v as num).toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'depositRupiah': 'deposit_rupiah',
    'shownProfitPercent': 'shown_profit_percent',
    'profitShownAfterDays': 'profit_shown_after_days',
    'collapseAfterDays': 'collapse_after_days',
  },
);

Map<String, dynamic> _$InvestmentSchemeToJson(_InvestmentScheme instance) => <String, dynamic>{
  'id': instance.id.toJson(),
  'name': instance.name,
  'deposit_rupiah': instance.depositRupiah,
  'shown_profit_percent': instance.shownProfitPercent,
  'profit_shown_after_days': instance.profitShownAfterDays,
  'collapse_after_days': instance.collapseAfterDays,
};
