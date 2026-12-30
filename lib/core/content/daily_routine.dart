import 'package:freezed_annotation/freezed_annotation.dart';

import 'event_category.dart';
import 'stat_effects.dart';

part 'daily_routine.freezed.dart';
part 'daily_routine.g.dart';

@freezed
abstract class DailyRoutine with _$DailyRoutine {
  const factory DailyRoutine({
    required String id,
    required EventCategory category,
    required String label,
    @Default(StatEffects()) StatEffects effects,
    @Default(StatEffects()) StatEffects effectsWhenBroke,
  }) = _DailyRoutine;

  factory DailyRoutine.fromJson(Map<String, Object?> json) => _$DailyRoutineFromJson(json);
}
