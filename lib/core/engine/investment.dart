import 'package:freezed_annotation/freezed_annotation.dart';

import '../content/content_ids.dart';
import '../content/investment_scheme.dart';
import 'money.dart';

part 'investment.freezed.dart';
part 'investment.g.dart';

@freezed
abstract class Investment with _$Investment {
  const Investment._();

  const factory Investment({
    required InvestmentSchemeId schemeId,
    required String schemeName,
    required int depositedRupiah,
    required int shownProfitPercent,
    required int profitShownDay,
    required int collapseDay,
  }) = _Investment;

  factory Investment.fromJson(Map<String, Object?> json) => _$InvestmentFromJson(json);

  factory Investment.startedOn(int dayNumber, InvestmentScheme scheme) {
    return Investment(
      schemeId: scheme.id,
      schemeName: scheme.name,
      depositedRupiah: scheme.depositRupiah,
      shownProfitPercent: scheme.shownProfitPercent,
      profitShownDay: dayNumber + scheme.profitShownAfterDays,
      collapseDay: dayNumber + scheme.collapseAfterDays,
    );
  }

  int shownBalanceRupiahOn(int dayNumber) {
    if (dayNumber < profitShownDay) {
      return depositedRupiah;
    }
    return depositedRupiah + percentOfRupiah(depositedRupiah, shownProfitPercent);
  }

  bool hasCollapsedOn(int dayNumber) => dayNumber >= collapseDay;
}
