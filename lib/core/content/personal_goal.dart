import 'package:freezed_annotation/freezed_annotation.dart';

import 'event_category.dart';
import 'stat_effects.dart';

part 'personal_goal.freezed.dart';
part 'personal_goal.g.dart';

@freezed
abstract class PersonalGoal with _$PersonalGoal {
  const factory PersonalGoal({
    required int level,
    required EventCategory category,
    required String title,
    required String reason,
    required String reachedText,
    required String missedText,
    required int priceRupiah,
    @Default(StatEffects()) StatEffects reward,
    String? illustration,
  }) = _PersonalGoal;

  factory PersonalGoal.fromJson(Map<String, Object?> json) => _$PersonalGoalFromJson(json);
}
