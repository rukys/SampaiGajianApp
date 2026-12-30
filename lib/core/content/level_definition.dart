import 'package:freezed_annotation/freezed_annotation.dart';

import 'character_expressions.dart';
import 'content_ids.dart';
import 'daily_routine.dart';
import 'day_plan.dart';
import 'fixed_expense.dart';
import 'scheduled_event.dart';
import 'starting_stats.dart';

part 'level_definition.freezed.dart';
part 'level_definition.g.dart';

@freezed
abstract class LevelDefinition with _$LevelDefinition {
  const factory LevelDefinition({
    required LevelId id,
    required int number,
    required String characterName,
    String? characterSummary,
    String? portrait,
    CharacterExpressions? expressions,
    LevelId? unlockAfterLevelId,
    required int daysPerRun,
    required int? salaryRupiah,
    SourceId? salarySourceId,
    @Default(<FixedExpense>[]) List<FixedExpense> fixedExpenses,
    required StartingStats startingStats,
    @Default(<String>[]) List<String> startingFlags,
    @Default(<DailyRoutine>[]) List<DailyRoutine> startingRoutines,
    @Default(<ScheduledEvent>[]) List<ScheduledEvent> scheduledEvents,
    required DayPlan dayPlan,
    EventId? exhaustedEventId,
    String? tuningNotes,
  }) = _LevelDefinition;

  factory LevelDefinition.fromJson(Map<String, Object?> json) => _$LevelDefinitionFromJson(json);
}
