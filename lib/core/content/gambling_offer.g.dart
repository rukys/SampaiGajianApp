// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gambling_offer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GamblingOffer _$GamblingOfferFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_GamblingOffer',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const ['id', 'stake_rupiah', 'payout_rupiah', 'win_chance_percent'],
    );
    final val = _GamblingOffer(
      id: $checkedConvert('id', (v) => GamblingOfferId.fromJson(v as String)),
      stakeRupiah: $checkedConvert('stake_rupiah', (v) => (v as num).toInt()),
      payoutRupiah: $checkedConvert('payout_rupiah', (v) => (v as num).toInt()),
      winChancePercent: $checkedConvert('win_chance_percent', (v) => (v as num).toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'stakeRupiah': 'stake_rupiah',
    'payoutRupiah': 'payout_rupiah',
    'winChancePercent': 'win_chance_percent',
  },
);

Map<String, dynamic> _$GamblingOfferToJson(_GamblingOffer instance) => <String, dynamic>{
  'id': instance.id.toJson(),
  'stake_rupiah': instance.stakeRupiah,
  'payout_rupiah': instance.payoutRupiah,
  'win_chance_percent': instance.winChancePercent,
};
