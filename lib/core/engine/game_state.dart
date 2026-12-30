import 'package:freezed_annotation/freezed_annotation.dart';

import '../content/content_ids.dart';
import '../content/daily_routine.dart';
import '../content/day_phase.dart';
import '../content/ending_type.dart';
import 'debt_ledger.dart';
import 'investment.dart';
import 'player_stats.dart';
import 'scheduled_follow_up.dart';

part 'game_state.freezed.dart';
part 'game_state.g.dart';

@freezed
abstract class GameState with _$GameState {
  const GameState._();

  const factory GameState({
    required LevelId levelId,
    required int dayNumber,
    required DayPhase phase,
    required PlayerStats stats,
    required int salaryRupiah,
    @Default(<String>[]) List<String> flags,
    @Default(DebtLedger()) DebtLedger debtLedger,
    @Default(<Investment>[]) List<Investment> investments,
    @Default(<ScheduledFollowUp>[]) List<ScheduledFollowUp> scheduledFollowUps,
    @Default(<String, int>{}) Map<String, int> occurrencesByEventId,
    @Default(<EventId>[]) List<EventId> drawnTodayEventIds,
    @Default(<EventId>[]) List<EventId> pendingEventIds,
    @Default(<DailyRoutine>[]) List<DailyRoutine> routines,
    @Default(<String, int>{}) Map<String, int> coveredDayByRoutineId,
    @Default(0) int lastDailyActionDay,
    @Default(<String, int>{}) Map<String, int> usesByDailyActionId,
    @Default(0) int goalSavingsRupiah,
    @Default(0) int reachedGoalCount,
    required int rngState,
    @Default(0) int betRngState,
    EndingType? ending,
  }) = _GameState;

  factory GameState.fromJson(Map<String, Object?> json) => _$GameStateFromJson(json);

  bool get hasEnded => ending != null;

  bool get hasPendingCard => pendingEventIds.isNotEmpty;

  EventId? get currentEventIdOrNull => pendingEventIds.isEmpty ? null : pendingEventIds.first;

  bool get hasReachedGoal => reachedGoalCount > 0;

  bool hasFlag(String flag) => flags.contains(flag);

  int usesOfDailyAction(DailyActionId actionId) => usesByDailyActionId[actionId.value] ?? 0;

  int occurrencesOf(EventId eventId) => occurrencesByEventId[eventId.value] ?? 0;
}
