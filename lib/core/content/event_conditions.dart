import 'package:freezed_annotation/freezed_annotation.dart';

import 'temptation_type.dart';

part 'event_conditions.freezed.dart';
part 'event_conditions.g.dart';

@freezed
abstract class EventConditions with _$EventConditions {
  const factory EventConditions({
    int? minDay,
    int? maxDay,
    @Default(<String>[]) List<String> requiresFlags,
    @Default(<String>[]) List<String> excludesFlags,
    int? minMoneyRupiah,
    int? maxMoneyRupiah,
    int? minEnergy,
    int? maxEnergy,
    int? minMood,
    int? maxMood,
    int? minRelationships,
    int? maxRelationships,
    int? minGamblingAddiction,
    int? minCreditScore,
    int? maxCreditScore,
    TemptationType? requiresOverdueDebtType,
    int? maxOccurrences,
  }) = _EventConditions;

  factory EventConditions.fromJson(Map<String, Object?> json) => _$EventConditionsFromJson(json);
}
