import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../content/content_ids.dart';
import '../content/ending_type.dart';
import '../content/level_definition.dart';
import 'daily_challenge.dart';
import 'player_progress.dart';
import 'session_providers.dart';

class ProgressController extends AsyncNotifier<PlayerProgress> {
  @override
  Future<PlayerProgress> build() async {
    return await ref.read(progressStoreProvider).load() ?? const PlayerProgress();
  }

  Future<void> recordLevelStarted(LevelId levelId) async {
    final current = await future;
    await _store(current.withLevelStarted(levelId));
  }

  Future<void> recordGuideSeen() async {
    final current = await future;
    await _store(current.withGuideSeen());
  }

  Future<void> recordUnlockSeen(LevelId levelId) async {
    final current = await future;
    await _store(current.withUnlockSeen(levelId));
  }

  Future<void> renameCharacter(LevelDefinition level, String typedName) async {
    final current = await future;
    await _store(current.withCharacterName(level, typedName));
  }

  Future<void> recordRunEnded({
    required LevelId levelId,
    required EndingType ending,
    required int stars,
    required bool reachedFinalDay,
    required bool reachedGoal,
  }) async {
    final current = await future;
    await _store(
      current.withRunEnded(
        levelId: levelId,
        ending: ending,
        stars: stars,
        reachedFinalDay: reachedFinalDay,
        reachedGoal: reachedGoal,
      ),
    );
  }

  Future<void> recordDailyChallenge(DailyChallengeResult result) async {
    final current = await future;
    await _store(current.withDailyChallengeResult(result, today: ref.read(todaySourceProvider)()));
  }

  Future<void> reset() async {
    await ref.read(progressStoreProvider).delete();
    state = const AsyncData(PlayerProgress());
  }

  Future<void> _store(PlayerProgress progress) async {
    state = AsyncData(progress);
    await ref.read(progressStoreProvider).save(progress);
  }
}
