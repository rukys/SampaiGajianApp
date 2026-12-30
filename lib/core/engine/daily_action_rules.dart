import '../content/content_bundle.dart';
import '../content/daily_action.dart';
import '../content/level_definition.dart';
import 'card_eligibility.dart';
import 'debt.dart';
import 'game_state.dart';
import 'personal_goal_rules.dart';
import 'run_log_entry.dart';
import 'stat_changes.dart';
import 'step_result.dart';

bool hasUsedDailyAction(GameState state) => state.lastDailyActionDay == state.dayNumber;

bool isDailyActionOffered(
  DailyAction action,
  GameState state,
  LevelDefinition level,
  ContentBundle content,
) {
  final maxUses = action.conditions.maxOccurrences;
  final isUsedUp = maxUses != null && state.usesOfDailyAction(action.id) >= maxUses;
  final hasGoalToSaveFor = !state.hasReachedGoal && content.goalOrNull(level.number) != null;
  return action.levels.contains(level.number) &&
      !isUsedUp &&
      (action.saveToGoalRupiah == null || hasGoalToSaveFor) &&
      (!action.repaysDebtEarly || state.debtLedger.hasDebts) &&
      areConditionsMetNow(action.conditions, state);
}

int dailyActionCostRupiah(
  DailyAction action,
  GameState state,
  LevelDefinition level,
  ContentBundle content,
) {
  final goal = content.goalOrNull(level.number);
  final plannedDepositRupiah = action.saveToGoalRupiah;
  final depositRupiah = goal == null || plannedDepositRupiah == null
      ? 0
      : goalDepositRupiah(state, goal, plannedDepositRupiah);
  final repaymentRupiah = action.repaysDebtEarly
      ? state.debtLedger.nextDueDebtOrNull?.amountDueRupiah ?? 0
      : 0;
  return depositRupiah + repaymentRupiah - action.effects.moneyRupiah;
}

StepResult takeDailyAction({
  required GameState state,
  required DailyAction action,
  required LevelDefinition level,
  required ContentBundle content,
}) {
  if (hasUsedDailyAction(state)) {
    return const StepRejected(StepRejection.dailyActionAlreadyUsed);
  }
  if (!isDailyActionOffered(action, state, level, content)) {
    return const StepRejected(StepRejection.dailyActionNotOffered);
  }
  final costRupiah = dailyActionCostRupiah(action, state, level, content);
  if (costRupiah > 0 && costRupiah > state.stats.moneyRupiah) {
    return const StepRejected(StepRejection.notEnoughMoney);
  }
  final change = applyStatEffects(state.stats, action.effects);
  final logEntries = <RunLogEntry>[
    RunLogEntry.dailyActionTaken(
      dayNumber: state.dayNumber,
      phase: state.phase,
      actionId: action.id,
      category: action.category,
      moneyDeltaRupiah: change.appliedEffects.moneyRupiah,
      energyDelta: change.appliedEffects.energy,
      moodDelta: change.appliedEffects.mood,
      relationshipsDelta: change.appliedEffects.relationships,
    ),
  ];
  final coveredRoutineId = action.coversRoutineTomorrow;
  final actedState = state.copyWith(
    stats: change.stats,
    lastDailyActionDay: state.dayNumber,
    usesByDailyActionId: {
      ...state.usesByDailyActionId,
      action.id.value: state.usesOfDailyAction(action.id) + 1,
    },
    coveredDayByRoutineId: {...state.coveredDayByRoutineId, ?coveredRoutineId: state.dayNumber + 1},
  );
  final repaidState = action.repaysDebtEarly ? _repayNextDebt(actedState, logEntries) : actedState;
  final goal = content.goalOrNull(level.number);
  final plannedDepositRupiah = action.saveToGoalRupiah;
  return StepApplied(
    state: goal == null || plannedDepositRupiah == null
        ? repaidState
        : saveToGoal(
            state: repaidState,
            goal: goal,
            plannedRupiah: plannedDepositRupiah,
            logEntries: logEntries,
          ),
    logEntries: logEntries,
  );
}

GameState _repayNextDebt(GameState state, List<RunLogEntry> logEntries) {
  final Debt? debt = state.debtLedger.nextDueDebtOrNull;
  if (debt == null) {
    return state;
  }
  final change = state.debtLedger.repayEarly(debt: debt, dayNumber: state.dayNumber);
  logEntries.addAll(change.logEntries);
  return state.copyWith(
    debtLedger: change.ledger,
    stats: state.stats.copyWith(moneyRupiah: state.stats.moneyRupiah + change.moneyChangeRupiah),
  );
}
