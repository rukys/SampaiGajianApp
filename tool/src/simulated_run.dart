import 'package:sampai_gajian/core/content/content_bundle.dart';
import 'package:sampai_gajian/core/content/content_ids.dart';
import 'package:sampai_gajian/core/engine/auto_play.dart';
import 'package:sampai_gajian/core/engine/free_action_policy.dart';
import 'package:sampai_gajian/core/engine/player_stats.dart';
import 'package:sampai_gajian/core/engine/run_log_entry.dart';
import 'package:sampai_gajian/core/engine/run_outcome.dart';
import 'package:sampai_gajian/core/engine/run_report_builder.dart';
import 'package:sampai_gajian/core/engine/run_start.dart';

class SimulatedRun {
  const SimulatedRun({
    required this.outcome,
    required this.finalDayNumber,
    required this.finalStats,
    required this.temptationsTaken,
    required this.cardCount,
    required this.distinctCardCount,
    required this.hasReachedGoal,
  });

  final RunOutcome outcome;
  final int finalDayNumber;
  final PlayerStats finalStats;
  final int temptationsTaken;
  final int cardCount;
  final int distinctCardCount;
  final bool hasReachedGoal;
}

class SimulationBatch {
  const SimulationBatch({required this.runs, required this.failedRunCount});

  final List<SimulatedRun> runs;
  final int failedRunCount;
}

SimulationBatch simulateRuns({
  required ContentBundle content,
  required LevelId levelId,
  required ChoicePolicy policy,
  FreeActionPolicy freeActionPolicy = noFreeAction,
  required int firstSeed,
  required int runCount,
}) {
  final runs = <SimulatedRun>[];
  var failedRunCount = 0;
  for (var seed = firstSeed; seed < firstSeed + runCount; seed++) {
    switch (startRun(content: content, levelId: levelId, seed: seed)) {
      case RunStarted(:final state):
        final playthrough = playUntilEnd(
          state: state,
          content: content,
          policy: policy,
          freeActionPolicy: freeActionPolicy,
        );
        if (playthrough.rejection != null) {
          failedRunCount++;
        }
        runs.add(_simulatedRunOf(playthrough, content));
      case RunStartFailed():
        failedRunCount++;
    }
  }
  return SimulationBatch(runs: runs, failedRunCount: failedRunCount);
}

SimulatedRun _simulatedRunOf(Playthrough playthrough, ContentBundle content) {
  final finalState = playthrough.finalState;
  return SimulatedRun(
    outcome: outcomeOf(finalState, content),
    finalDayNumber: finalState.dayNumber,
    finalStats: finalState.stats,
    temptationsTaken: playthrough.logEntries.where(_isTemptationTaken).length,
    cardCount: finalState.occurrencesByEventId.values.fold<int>(0, (total, count) => total + count),
    distinctCardCount: finalState.occurrencesByEventId.length,
    hasReachedGoal: finalState.hasReachedGoal,
  );
}

bool _isTemptationTaken(RunLogEntry entry) {
  return switch (entry) {
    LoanTaken() || BetSettled() || InvestmentCollapsed() => true,
    _ => false,
  };
}
