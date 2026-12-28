import '../content/choice.dart';
import '../content/content_bundle.dart';

int upfrontCostRupiah(Choice choice, ContentBundle content) {
  final offerId = choice.placeBet;
  final schemeId = choice.investIn;
  final stakeRupiah = offerId == null ? 0 : content.gamblingOfferOrNull(offerId)?.stakeRupiah ?? 0;
  final depositRupiah = schemeId == null
      ? 0
      : content.investmentSchemeOrNull(schemeId)?.depositRupiah ?? 0;
  return stakeRupiah + depositRupiah;
}

bool canAffordChoice({
  required Choice choice,
  required int moneyRupiah,
  required ContentBundle content,
}) {
  final costRupiah = upfrontCostRupiah(choice, content);
  return costRupiah == 0 || moneyRupiah >= costRupiah;
}
