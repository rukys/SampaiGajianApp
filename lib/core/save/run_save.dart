import 'package:freezed_annotation/freezed_annotation.dart';

import '../engine/game_state.dart';
import '../engine/run_log_entry.dart';
import '../session/daily_challenge.dart';

part 'run_save.freezed.dart';
part 'run_save.g.dart';

const currentRunSaveSchemaVersion = 1;

@freezed
abstract class RunSave with _$RunSave {
  const factory RunSave({
    required int schemaVersion,
    required int contentFingerprint,
    required int seed,
    required GameState state,
    required List<RunLogEntry> logEntries,
    ChallengeDate? challengeDate,
  }) = _RunSave;

  factory RunSave.fromJson(Map<String, Object?> json) => _$RunSaveFromJson(json);
}
