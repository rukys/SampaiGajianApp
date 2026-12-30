import '../../core/content/content_bundle.dart';
import '../../core/session/level_access.dart';
import '../../core/session/player_progress.dart';

typedef MapStop = ({
  int levelNumber,
  String locationName,
  LevelAccess access,
  int bestStars,
  bool isCompleted,
  String? lastPlayedPortrait,
  bool isNewlyUnlocked,
});

List<MapStop> mapStopsFor(ContentBundle content, PlayerProgress progress) {
  final levelNumbers = <int>{
    ...?content.city?.locations.map((location) => location.levelNumber),
    ...content.levels.map((level) => level.number),
  }.toList()..sort();
  return [for (final levelNumber in levelNumbers) _stopFor(levelNumber, content, progress)];
}

MapStop _stopFor(int levelNumber, ContentBundle content, PlayerProgress progress) {
  final access = levelAccessFor(levelNumber: levelNumber, content: content, progress: progress);
  final level = switch (access) {
    LevelPlayable(:final level) => level,
    LevelLocked() || LevelInPreparation() => null,
  };
  final isLastPlayed = level != null && progress.lastPlayedLevelId == level.id.value;
  final bestStars = level == null ? 0 : progress.bestStarsFor(level.id);
  final isCompleted = level != null && (bestStars > 0 || progress.hasFinished(level.id));
  return (
    levelNumber: levelNumber,
    locationName: content.city?.locationNameFor(levelNumber) ?? '',
    access: access,
    bestStars: bestStars,
    isCompleted: isCompleted,
    lastPlayedPortrait: isLastPlayed ? level.portrait : null,
    isNewlyUnlocked:
        level != null &&
        levelNumber > firstLevelNumber &&
        !isCompleted &&
        !isLastPlayed &&
        !progress.hasSeenUnlockOf(level.id),
  );
}
