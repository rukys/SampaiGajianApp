import 'package:freezed_annotation/freezed_annotation.dart';

part 'ending_rules.freezed.dart';
part 'ending_rules.g.dart';

@freezed
abstract class EndingRules with _$EndingRules {
  const factory EndingRules({
    required int nearZeroMoneyMaxRupiah,
    required int debtLimitRupiah,
    required int badDebtOverdueDays,
    String? tuningNotes,
  }) = _EndingRules;

  factory EndingRules.fromJson(Map<String, Object?> json) => _$EndingRulesFromJson(json);
}
