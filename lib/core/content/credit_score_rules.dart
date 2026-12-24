import 'package:freezed_annotation/freezed_annotation.dart';

part 'credit_score_rules.freezed.dart';
part 'credit_score_rules.g.dart';

@freezed
abstract class CreditScoreRules with _$CreditScoreRules {
  const factory CreditScoreRules({
    @Default(1) int startingScore,
    @Default(1) int bestScore,
    @Default(5) int worstScore,
    @Default(1) int latePaymentIncrease,
  }) = _CreditScoreRules;

  factory CreditScoreRules.fromJson(Map<String, Object?> json) => _$CreditScoreRulesFromJson(json);
}
