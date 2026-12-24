import 'package:freezed_annotation/freezed_annotation.dart';

import 'day_phase.dart';
import 'phase_plan.dart';

part 'day_plan.freezed.dart';
part 'day_plan.g.dart';

@freezed
abstract class DayPlan with _$DayPlan {
  const DayPlan._();

  const factory DayPlan({
    @Default(PhasePlan()) PhasePlan morning,
    @Default(PhasePlan()) PhasePlan midday,
    @Default(PhasePlan()) PhasePlan events,
    @Default(PhasePlan()) PhasePlan night,
  }) = _DayPlan;

  factory DayPlan.fromJson(Map<String, Object?> json) => _$DayPlanFromJson(json);

  PhasePlan planFor(DayPhase phase) {
    return switch (phase) {
      DayPhase.morning => morning,
      DayPhase.midday => midday,
      DayPhase.events => events,
      DayPhase.night => night,
    };
  }
}
