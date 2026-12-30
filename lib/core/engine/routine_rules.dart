import '../content/daily_routine.dart';
import '../content/level_definition.dart';
import 'game_state.dart';
import 'run_log_entry.dart';
import 'stat_changes.dart';

List<DailyRoutine> activeRoutines(GameState state, LevelDefinition level) {
  final chosenById = {for (final routine in state.routines) routine.id: routine};
  final startingIds = {for (final routine in level.startingRoutines) routine.id};
  return [
    for (final routine in level.startingRoutines) chosenById[routine.id] ?? routine,
    for (final routine in state.routines)
      if (!startingIds.contains(routine.id)) routine,
  ];
}

List<DailyRoutine> routinesAfterChange(List<DailyRoutine> routines, DailyRoutine? changedRoutine) {
  if (changedRoutine == null) {
    return routines;
  }
  return [
    for (final routine in routines)
      if (routine.id != changedRoutine.id) routine,
    changedRoutine,
  ];
}

GameState applyRoutines(GameState state, LevelDefinition level, List<RunLogEntry> logEntries) {
  var currentState = state;
  for (final routine in activeRoutines(state, level)) {
    currentState = _applyRoutine(currentState, routine, logEntries);
  }
  return currentState;
}

GameState _applyRoutine(GameState state, DailyRoutine routine, List<RunLogEntry> logEntries) {
  final isCovered = state.coveredDayByRoutineId[routine.id] == state.dayNumber;
  final plannedEffects = isCovered ? routine.effects.copyWith(moneyRupiah: 0) : routine.effects;
  final isBroke =
      plannedEffects.moneyRupiah < 0 && state.stats.moneyRupiah < -plannedEffects.moneyRupiah;
  final change = applyStatEffects(state.stats, isBroke ? routine.effectsWhenBroke : plannedEffects);
  logEntries.add(
    RunLogEntry.routineFollowed(
      dayNumber: state.dayNumber,
      routineId: routine.id,
      label: routine.label,
      category: routine.category,
      moneyDeltaRupiah: change.appliedEffects.moneyRupiah,
      energyDelta: change.appliedEffects.energy,
      moodDelta: change.appliedEffects.mood,
      relationshipsDelta: change.appliedEffects.relationships,
      isBroke: isBroke,
      isCovered: isCovered,
    ),
  );
  return state.copyWith(stats: change.stats);
}
