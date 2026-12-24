// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'city_price.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CityPrice _$CityPriceFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_CityPrice', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['id', 'label', 'amount_rupiah', 'source_id']);
      final val = _CityPrice(
        id: $checkedConvert('id', (v) => v as String),
        label: $checkedConvert('label', (v) => v as String),
        amountRupiah: $checkedConvert('amount_rupiah', (v) => (v as num?)?.toInt()),
        sourceId: $checkedConvert('source_id', (v) => SourceId.fromJson(v as String)),
      );
      return val;
    }, fieldKeyMap: const {'amountRupiah': 'amount_rupiah', 'sourceId': 'source_id'});

Map<String, dynamic> _$CityPriceToJson(_CityPrice instance) => <String, dynamic>{
  'id': instance.id,
  'label': instance.label,
  'amount_rupiah': instance.amountRupiah,
  'source_id': instance.sourceId.toJson(),
};
