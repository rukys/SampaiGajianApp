import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../content/content_bundle.dart';
import '../content/content_ids.dart';
import '../engine/player_action.dart';
import '../save/run_save_load.dart';
import 'active_run.dart';
import 'daily_challenge.dart';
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

  Future<bool> startNewRun(LevelId levelId, {ChallengeDate? challengeDate}) async {
    final content = await ref.read(contentProvider.future);
    final level = content.bundle.levelOrNull(levelId);
    if (level == null) {
      return false;
    }
    final run = startActiveRun(
      content: content.bundle,
      levelId: levelId,
      seed: challengeDate?.seedFor(level) ?? ref.read(seedSourceProvider)(),
      challengeDate: challengeDate,
    );
    if (run == null) {
      return false;
    }
    await ref
        .read(saveRepositoryProvider)
        .saveRun(run.toSave(contentFingerprint: content.fingerprint));
    state = AsyncData(RunSession(run: run));
    await ref.read(progressProvider.notifier).recordLevelStarted(levelId);
    return true;
  }

  Future<void> discardRun() async {
    await ref.read(saveRepositoryProvider).deleteRun();
    state = const AsyncData(RunSession());
  }

  void acknowledgeDiscardedRun() {
    final session = state.value;
    if (session != null && session.savedRunWasDiscarded) {
      state = AsyncData(RunSession(run: session.run));
    }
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
        if (!run.state.hasEnded && advancedRun.state.hasEnded) {
          await _recordRunEnded(advancedRun, content.bundle);
        }
        if (shouldSave) {
          await ref
              .read(saveRepositoryProvider)
              .saveRun(advancedRun.toSave(contentFingerprint: content.fingerprint));
        }
      case RunAdvanceRejected():
        return;
    }
  }

  Future<void> _recordRunEnded(ActiveRun run, ContentBundle content) async {
    final ending = run.state.ending;
    final level = content.levelOrNull(run.state.levelId);
    if (ending == null || level == null) {
      return;
    }
    await ref
        .read(progressProvider.notifier)
        .recordRunEnded(
          levelId: level.id,
          ending: ending,
          stars: content.endingOrNull(ending)?.stars ?? 0,
          reachedFinalDay: run.state.dayNumber >= level.daysPerRun,
          reachedGoal: run.state.hasReachedGoal,
        );
    final challengeDate = run.challengeDate;
    if (challengeDate == null) {
      return;
    }
    await ref
        .read(progressProvider.notifier)
        .recordDailyChallenge(
          DailyChallengeResult(
            date: challengeDate,
            levelId: level.id.value,
            stars: content.endingOrNull(ending)?.stars ?? 0,
            finalMoneyRupiah: run.state.stats.moneyRupiah,
            outstandingDebtRupiah: run.state.debtLedger.totalOutstandingRupiah,
          ),
        );
  }
}
