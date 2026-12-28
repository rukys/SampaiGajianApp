// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'investment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Investment _$InvestmentFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Investment',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'scheme_id',
        'scheme_name',
        'deposited_rupiah',
        'shown_profit_percent',
        'profit_shown_day',
        'collapse_day',
      ],
    );
    final val = _Investment(
      schemeId: $checkedConvert('scheme_id', (v) => InvestmentSchemeId.fromJson(v as String)),
      schemeName: $checkedConvert('scheme_name', (v) => v as String),
      depositedRupiah: $checkedConvert('deposited_rupiah', (v) => (v as num).toInt()),
      shownProfitPercent: $checkedConvert('shown_profit_percent', (v) => (v as num).toInt()),
      profitShownDay: $checkedConvert('profit_shown_day', (v) => (v as num).toInt()),
      collapseDay: $checkedConvert('collapse_day', (v) => (v as num).toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'schemeId': 'scheme_id',
    'schemeName': 'scheme_name',
    'depositedRupiah': 'deposited_rupiah',
    'shownProfitPercent': 'shown_profit_percent',
    'profitShownDay': 'profit_shown_day',
    'collapseDay': 'collapse_day',
  },
);

Map<String, dynamic> _$InvestmentToJson(_Investment instance) => <String, dynamic>{
  'scheme_id': instance.schemeId.toJson(),
  'scheme_name': instance.schemeName,
  'deposited_rupiah': instance.depositedRupiah,
  'shown_profit_percent': instance.shownProfitPercent,
  'profit_shown_day': instance.profitShownDay,
  'collapse_day': instance.collapseDay,
};
