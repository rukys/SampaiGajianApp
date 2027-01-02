import '../content/content_bundle.dart';
import '../content/level_definition.dart';
import 'player_progress.dart';

sealed class LevelAccess {
  const LevelAccess();
}

final class LevelPlayable extends LevelAccess {
  const LevelPlayable(this.level);

  final LevelDefinition level;
}

final class LevelLocked extends LevelAccess {
  const LevelLocked({required this.previousLevelNumber, required this.requiredDay});

  final int previousLevelNumber;
  final int requiredDay;
}

final class LevelInPreparation extends LevelAccess {
  const LevelInPreparation();
}

const firstLevelNumber = 1;

LevelAccess levelAccessFor({
  required int levelNumber,
  required ContentBundle content,
  required PlayerProgress progress,
  required bool unlockAllLevels,
}) {
  final level = _levelByNumber(content, levelNumber);
  if (levelNumber > firstLevelNumber && !unlockAllLevels) {
    final unlockLevelId = level?.unlockAfterLevelId;
    final unlockLevel = unlockLevelId == null
        ? _levelByNumber(content, levelNumber - 1)
        : content.levelOrNull(unlockLevelId);
    if (unlockLevel == null) {
      return const LevelInPreparation();
    }
    if (!progress.hasFinished(unlockLevel.id)) {
      return LevelLocked(
        previousLevelNumber: unlockLevel.number,
        requiredDay: unlockLevel.daysPerRun,
      );
    }
  }
  return level == null ? const LevelInPreparation() : LevelPlayable(level);
}

LevelDefinition? _levelByNumber(ContentBundle content, int levelNumber) {
  for (final level in content.levels) {
    if (level.number == levelNumber) {
      return level;
    }
  }
  return null;
}
