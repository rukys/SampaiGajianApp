import 'package:freezed_annotation/freezed_annotation.dart';

import 'content_ids.dart';

part 'gambling_offer.freezed.dart';
part 'gambling_offer.g.dart';

@freezed
abstract class GamblingOffer with _$GamblingOffer {
  const factory GamblingOffer({
    required GamblingOfferId id,
    required int stakeRupiah,
    required int payoutRupiah,
    required int winChancePercent,
  }) = _GamblingOffer;

  factory GamblingOffer.fromJson(Map<String, Object?> json) => _$GamblingOfferFromJson(json);
}
