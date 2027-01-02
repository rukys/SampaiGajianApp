import '../content/content_bundle.dart';
import '../content/content_ids.dart';
import '../engine/game_engine.dart';
import '../engine/player_action.dart';
import '../engine/run_start.dart';
import '../engine/step_result.dart';
import 'active_run.dart';
import 'daily_challenge.dart';

sealed class RunAdvance {
  const RunAdvance();
}

final class RunAdvanced extends RunAdvance {
  const RunAdvanced({required this.run, required this.shouldSave});

  final ActiveRun run;
  final bool shouldSave;
}

final class RunAdvanceRejected extends RunAdvance {
  const RunAdvanceRejected(this.reason);

  final StepRejection reason;
}

ActiveRun? startActiveRun({
  required ContentBundle content,
  required LevelId levelId,
  required int seed,
  ChallengeDate? challengeDate,
}) {
  return switch (startRun(content: content, levelId: levelId, seed: seed)) {
    RunStarted(:final state, :final logEntries) => ActiveRun(
      seed: seed,
      state: state,
      logEntries: logEntries,
      lastStepEntries: logEntries,
      challengeDate: challengeDate,
    ),
    RunStartFailed() => null,
  };
}

RunAdvance advanceRun(ActiveRun run, PlayerAction action, ContentBundle content) {
  return switch (applyAction(run.state, action, content)) {
    StepApplied(:final state, :final logEntries) => RunAdvanced(
      run: ActiveRun(
        seed: run.seed,
        state: withoutUnknownPendingCards(state, content),
        logEntries: [...run.logEntries, ...logEntries],
        lastStepEntries: logEntries,
        challengeDate: run.challengeDate,
      ),
      shouldSave: state.hasEnded || state.dayNumber != run.state.dayNumber,
    ),
    StepRejected(:final reason) => RunAdvanceRejected(reason),
  };
}
