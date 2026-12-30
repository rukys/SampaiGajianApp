import '../content/day_phase.dart';
import 'game_state.dart';
import 'player_action.dart';
import 'run_log_entry.dart';

typedef FreeActionPolicy = PlayerAction? Function(GameState state);

typedef RecordedFreeAction = ({int dayNumber, DayPhase phase, PlayerAction action});

PlayerAction? noFreeAction(GameState state) => null;

List<RecordedFreeAction> recordedFreeActionsFrom(List<RunLogEntry> logEntries) {
  return [
    for (final entry in logEntries)
      if (entry case DailyActionTaken(:final dayNumber, :final phase, :final actionId))
        (
          dayNumber: dayNumber,
          phase: phase,
          action: PlayerAction.dailyActionSelected(actionId: actionId),
        )
      else if (entry case GoalSavingsWithdrawn(:final dayNumber, :final phase))
        (
          dayNumber: dayNumber,
          phase: phase,
          action: const PlayerAction.goalSavingsWithdrawalRequested(),
        ),
  ];
}

FreeActionPolicy recordedFreeActionPolicy(List<RecordedFreeAction> recordedActions) {
  var nextPosition = 0;
  return (state) {
    while (nextPosition < recordedActions.length &&
        _isBefore(recordedActions[nextPosition], state)) {
      nextPosition++;
    }
    if (nextPosition >= recordedActions.length) {
      return null;
    }
    final recorded = recordedActions[nextPosition];
    if (recorded.dayNumber != state.dayNumber || recorded.phase != state.phase) {
      return null;
    }
    nextPosition++;
    return recorded.action;
  };
}

bool _isBefore(RecordedFreeAction recorded, GameState state) {
  return recorded.dayNumber < state.dayNumber ||
      (recorded.dayNumber == state.dayNumber && recorded.phase.index < state.phase.index);
}
