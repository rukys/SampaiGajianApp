import 'package:freezed_annotation/freezed_annotation.dart';

import 'content_ids.dart';
import 'event_category.dart';
import 'event_conditions.dart';
import 'stat_effects.dart';

part 'daily_action.freezed.dart';
part 'daily_action.g.dart';

@freezed
abstract class DailyAction with _$DailyAction {
  const factory DailyAction({
    required DailyActionId id,
    required List<int> levels,
    required EventCategory category,
    required String label,
    required String description,
    @Default(EventConditions()) EventConditions conditions,
    @Default(StatEffects()) StatEffects effects,
    String? coversRoutineTomorrow,
    int? saveToGoalRupiah,
    @Default(false) bool repaysDebtEarly,
  }) = _DailyAction;

  factory DailyAction.fromJson(Map<String, Object?> json) => _$DailyActionFromJson(json);
}
