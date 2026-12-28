import 'package:freezed_annotation/freezed_annotation.dart';

import 'gambling_offer.dart';

part 'gambling_rules.freezed.dart';
part 'gambling_rules.g.dart';

@freezed
abstract class GamblingRules with _$GamblingRules {
  const factory GamblingRules({
    int? addictionPointsPerExtraWeight,
    @Default(<GamblingOffer>[]) List<GamblingOffer> offers,
  }) = _GamblingRules;

  factory GamblingRules.fromJson(Map<String, Object?> json) => _$GamblingRulesFromJson(json);
}
