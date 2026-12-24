import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../content/content_ids.dart';
import '../engine/player_action.dart';
import '../save/run_save_load.dart';
import 'active_run.dart';
import 'run_advance.dart';
import 'run_session.dart';
import 'session_providers.dart';

class RunSessionController extends AsyncNotifier<RunSession> {
  @override
  Future<RunSession> build() async {
    final content = await ref.watch(contentProvider.future);
    final load = await ref.read(saveRepositoryProvider).loadRun();
    return switch (load) {
      NoRunSave() => const RunSession(),
      RunSaveLoaded(:final save) => RunSession(run: ActiveRun.fromSave(save, content.bundle)),
      RunSaveDiscarded() => const RunSession(savedRunWasDiscarded: true),
    };
  }

  Future<bool> startNewRun(LevelId levelId) async {
    final content = await ref.read(contentProvider.future);
    final run = startActiveRun(
      content: content.bundle,
      levelId: levelId,
      seed: ref.read(seedSourceProvider)(),
    );
    if (run == null) {
      return false;
    }
    await ref
        .read(saveRepositoryProvider)
        .saveRun(run.toSave(contentFingerprint: content.fingerprint));
    state = AsyncData(RunSession(run: run));
    return true;
  }

  Future<void> perform(PlayerAction action) async {
    final run = state.value?.run;
    if (run == null) {
      return;
    }
    final content = await ref.read(contentProvider.future);
    switch (advanceRun(run, action, content.bundle)) {
      case RunAdvanced(run: final advancedRun, :final shouldSave):
        state = AsyncData(RunSession(run: advancedRun));
        if (shouldSave) {
          await ref
              .read(saveRepositoryProvider)
              .saveRun(advancedRun.toSave(contentFingerprint: content.fingerprint));
        }
      case RunAdvanceRejected():
        return;
    }
  }
}
