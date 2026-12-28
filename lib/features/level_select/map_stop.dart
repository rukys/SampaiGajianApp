import '../../core/content/content_bundle.dart';
import '../../core/session/level_access.dart';
import '../../core/session/player_progress.dart';

typedef MapStop = ({int levelNumber, String locationName, LevelAccess access, int bestStars});

List<MapStop> mapStopsFor(ContentBundle content, PlayerProgress progress) {
  final levelNumbers = <int>{
    ...?content.city?.locations.map((location) => location.levelNumber),
    ...content.levels.map((level) => level.number),
  }.toList()..sort();
  return [for (final levelNumber in levelNumbers) _stopFor(levelNumber, content, progress)];
}

MapStop _stopFor(int levelNumber, ContentBundle content, PlayerProgress progress) {
  final access = levelAccessFor(levelNumber: levelNumber, content: content, progress: progress);
  return (
    levelNumber: levelNumber,
    locationName: content.city?.locationNameFor(levelNumber) ?? '',
    access: access,
    bestStars: switch (access) {
      LevelPlayable(:final level) => progress.bestStarsFor(level.id),
      LevelLocked() || LevelInPreparation() => 0,
    },
  );
}
