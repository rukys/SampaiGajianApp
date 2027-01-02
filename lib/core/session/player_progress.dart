import 'package:freezed_annotation/freezed_annotation.dart';

import '../content/content_ids.dart';
import '../content/ending_type.dart';
import '../content/level_definition.dart';
import 'character_name.dart';
import 'daily_challenge.dart';

part 'player_progress.freezed.dart';
part 'player_progress.g.dart';

@freezed
abstract class PlayerProgress with _$PlayerProgress {
  const PlayerProgress._();

  const factory PlayerProgress({
    @Default(<String, int>{}) Map<String, int> bestStarsByLevelId,
    @Default(<String>[]) List<String> finishedLevelIds,
    @Default(<EndingType>[]) List<EndingType> seenEndings,
    @Default(<String>[]) List<String> reachedGoalLevelIds,
    String? lastPlayedLevelId,
    @Default(false) bool hasSeenGuide,
    @Default(<String>[]) List<String> seenUnlockLevelIds,
    @Default(<String, String>{}) Map<String, String> characterNamesByLevelId,
    @Default(<DailyChallengeResult>[]) List<DailyChallengeResult> dailyChallengeResults,
  }) = _PlayerProgress;

  factory PlayerProgress.fromJson(Map<String, Object?> json) => _$PlayerProgressFromJson(json);

  int bestStarsFor(LevelId levelId) => bestStarsByLevelId[levelId.value] ?? 0;

  bool hasFinished(LevelId levelId) => finishedLevelIds.contains(levelId.value);

  bool hasReachedGoalOf(LevelId levelId) => reachedGoalLevelIds.contains(levelId.value);

  bool hasSeenUnlockOf(LevelId levelId) => seenUnlockLevelIds.contains(levelId.value);

  String characterNameFor(LevelDefinition level) =>
      characterNamesByLevelId[level.id.value] ?? level.characterName;

  int get totalStars =>
      bestStarsByLevelId.values.fold<int>(0, (int total, int stars) => total + stars);

  PlayerProgress withLevelStarted(LevelId levelId) => copyWith(lastPlayedLevelId: levelId.value);

  PlayerProgress withGuideSeen() => copyWith(hasSeenGuide: true);

  PlayerProgress withUnlockSeen(LevelId levelId) {
    return hasSeenUnlockOf(levelId)
        ? this
        : copyWith(seenUnlockLevelIds: [...seenUnlockLevelIds, levelId.value]);
  }

  PlayerProgress withCharacterName(LevelDefinition level, String typedName) {
    final name = tidyCharacterName(typedName);
    final isOriginalName = name.isEmpty || name == level.characterName;
    return copyWith(
      characterNamesByLevelId: {
        for (final MapEntry(key: levelId, value: savedName) in characterNamesByLevelId.entries)
          if (levelId != level.id.value) levelId: savedName,
        if (!isOriginalName) level.id.value: name,
      },
    );
  }

  DailyChallengeResult? dailyChallengeResultOrNull(ChallengeDate date, LevelId levelId) {
    for (final result in dailyChallengeResults) {
      if (result.isFor(date, levelId)) {
        return result;
      }
    }
    return null;
  }

  PlayerProgress withDailyChallengeResult(
    DailyChallengeResult result, {
    required ChallengeDate today,
  }) {
    final levelId = LevelId(result.levelId);
    final previous = dailyChallengeResultOrNull(result.date, levelId);
    return copyWith(
      dailyChallengeResults: [
        for (final saved in dailyChallengeResults)
          if (!saved.isFor(result.date, levelId) &&
              (saved.date == today || saved.date == result.date))
            saved,
        if (previous == null || result.isBetterThan(previous)) result else previous,
      ],
    );
  }

  PlayerProgress withRunEnded({
    required LevelId levelId,
    required EndingType ending,
    required int stars,
    required bool reachedFinalDay,
    bool reachedGoal = false,
  }) {
    final previousBest = bestStarsFor(levelId);
    return copyWith(
      bestStarsByLevelId: {
        ...bestStarsByLevelId,
        levelId.value: stars > previousBest ? stars : previousBest,
      },
      finishedLevelIds: reachedFinalDay && !hasFinished(levelId)
          ? [...finishedLevelIds, levelId.value]
          : finishedLevelIds,
      seenEndings: seenEndings.contains(ending) ? seenEndings : [...seenEndings, ending],
      reachedGoalLevelIds: reachedGoal && !hasReachedGoalOf(levelId)
          ? [...reachedGoalLevelIds, levelId.value]
          : reachedGoalLevelIds,
      lastPlayedLevelId: levelId.value,
    );
  }
}
