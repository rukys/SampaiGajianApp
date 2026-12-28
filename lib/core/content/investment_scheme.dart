import 'package:freezed_annotation/freezed_annotation.dart';

import 'content_ids.dart';

part 'investment_scheme.freezed.dart';
part 'investment_scheme.g.dart';

@freezed
abstract class InvestmentScheme with _$InvestmentScheme {
  const factory InvestmentScheme({
    required InvestmentSchemeId id,
    required String name,
    required int depositRupiah,
    required int shownProfitPercent,
    required int profitShownAfterDays,
    required int collapseAfterDays,
  }) = _InvestmentScheme;

  factory InvestmentScheme.fromJson(Map<String, Object?> json) => _$InvestmentSchemeFromJson(json);
}
