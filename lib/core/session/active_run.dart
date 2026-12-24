import '../content/content_bundle.dart';
import '../engine/game_engine.dart';
import '../engine/game_state.dart';
import '../engine/run_log_entry.dart';
import '../save/run_save.dart';

class ActiveRun {
  ActiveRun({
    required this.seed,
    required this.state,
    required List<RunLogEntry> logEntries,
    List<RunLogEntry> lastStepEntries = const [],
  }) : logEntries = List.unmodifiable(logEntries),
       lastStepEntries = List.unmodifiable(lastStepEntries);

  factory ActiveRun.fromSave(RunSave save, ContentBundle content) {
    return ActiveRun(
      seed: save.seed,
      state: withoutUnknownPendingCards(save.state, content),
      logEntries: save.logEntries,
    );
  }

  final int seed;
  final GameState state;
  final List<RunLogEntry> logEntries;
  final List<RunLogEntry> lastStepEntries;

  RunSave toSave({required int contentFingerprint}) {
    return RunSave(
      schemaVersion: currentRunSaveSchemaVersion,
      contentFingerprint: contentFingerprint,
      seed: seed,
      state: state,
      logEntries: logEntries,
    );
  }
}
