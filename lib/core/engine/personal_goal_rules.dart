import 'dart:math' as math;

import '../content/content_bundle.dart';
import '../content/level_definition.dart';
import '../content/personal_goal.dart';
import 'game_state.dart';
import 'run_log_entry.dart';
import 'stat_changes.dart';

PersonalGoal? activeGoalOrNull(GameState state, LevelDefinition level, ContentBundle content) {
  return content.goalsOf(level.number).elementAtOrNull(state.reachedGoalCount);
}

List<PersonalGoal> reachedGoals(GameState state, LevelDefinition level, ContentBundle content) {
  return content.goalsOf(level.number).take(state.reachedGoalCount).toList();
}

int goalDepositRupiah(GameState state, PersonalGoal goal, int plannedRupiah) {
  return math.min(plannedRupiah, goal.priceRupiah - state.goalSavingsRupiah);
}

GameState saveToGoal({
  required GameState state,
  required PersonalGoal goal,
  required int plannedRupiah,
  required List<RunLogEntry> logEntries,
}) {
  final depositRupiah = goalDepositRupiah(state, goal, plannedRupiah);
  final savingsRupiah = state.goalSavingsRupiah + depositRupiah;
  logEntries.add(
    RunLogEntry.goalDeposited(dayNumber: state.dayNumber, amountRupiah: depositRupiah),
  );
  final savedState = state.copyWith(
    goalSavingsRupiah: savingsRupiah,
    stats: state.stats.copyWith(moneyRupiah: state.stats.moneyRupiah - depositRupiah),
  );
  if (savingsRupiah < goal.priceRupiah) {
    return savedState;
  }
  final reward = applyStatEffects(savedState.stats, goal.reward);
  logEntries.add(
    RunLogEntry.goalReached(
      dayNumber: state.dayNumber,
      category: goal.category,
      priceRupiah: goal.priceRupiah,
      energyDelta: reward.appliedEffects.energy,
      moodDelta: reward.appliedEffects.mood,
      relationshipsDelta: reward.appliedEffects.relationships,
    ),
  );
  return savedState.copyWith(
    goalSavingsRupiah: 0,
    reachedGoalCount: state.reachedGoalCount + 1,
    stats: reward.stats,
  );
}

GameState withdrawGoalSavings(GameState state, List<RunLogEntry> logEntries) {
  logEntries.add(
    RunLogEntry.goalSavingsWithdrawn(
      dayNumber: state.dayNumber,
      phase: state.phase,
      amountRupiah: state.goalSavingsRupiah,
    ),
  );
  return _withSavingsInWallet(state);
}

GameState returnGoalSavings(GameState state, List<RunLogEntry> logEntries) {
  if (state.goalSavingsRupiah == 0) {
    return state;
  }
  logEntries.add(
    RunLogEntry.goalSavingsReturned(
      dayNumber: state.dayNumber,
      amountRupiah: state.goalSavingsRupiah,
    ),
  );
  return _withSavingsInWallet(state);
}

GameState _withSavingsInWallet(GameState state) {
  return state.copyWith(
    goalSavingsRupiah: 0,
    stats: state.stats.copyWith(moneyRupiah: state.stats.moneyRupiah + state.goalSavingsRupiah),
  );
}
