import 'game_state.dart';
import 'run_log_entry.dart';

enum StepRejection {
  runAlreadyEnded,
  noCardToChoose,
  choiceOutOfRange,
  notEnoughMoney,
  dailyActionAlreadyUsed,
  dailyActionNotOffered,
  noGoalSavings,
  cardsStillPending,
  actionNotAllowedInPhase,
  currentCardMissingFromContent,
  levelMissingFromContent,
}

sealed class StepResult {
  const StepResult();
}

final class StepApplied extends StepResult {
  const StepApplied({required this.state, required this.logEntries});

  final GameState state;
  final List<RunLogEntry> logEntries;
}

final class StepRejected extends StepResult {
  const StepRejected(this.reason);

  final StepRejection reason;
}
