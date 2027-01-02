import 'package:sampai_gajian/core/content/content_bundle.dart';
import 'package:sampai_gajian/core/content/content_ids.dart';
import 'package:sampai_gajian/core/content/ending_type.dart';
import 'package:sampai_gajian/core/content/level_definition.dart';
import 'package:sampai_gajian/core/session/level_access.dart';
import 'package:sampai_gajian/core/session/player_progress.dart';
import 'package:test/test.dart';

import '../test_content.dart';

const _secondLevelId = LevelId('level_two');
const _secondLevelNumber = 2;
const _thirdLevelNumber = 3;
const _firstLevelDays = 3;

ContentBundle _bundleWithLevels(List<LevelDefinition> levels) {
  final base = testBundle();
  return ContentBundle(
    levels: levels,
    eventCards: base.eventCards,
    endingRules: base.endingRules,
    endings: base.endings,
    creditScoreRules: base.creditScoreRules,
    loanProducts: base.loanProducts,
    sources: base.sources,
  );
}

void main() {
  final firstLevel = testLevel(daysPerRun: _firstLevelDays);
  final secondLevel = firstLevel.copyWith(id: _secondLevelId, number: _secondLevelNumber);
  final content = _bundleWithLevels([firstLevel, secondLevel]);

  PlayerProgress finishedFirstLevel({required bool reachedFinalDay}) {
    return const PlayerProgress().withRunEnded(
      levelId: testLevelId,
      ending: EndingType.burnout,
      stars: 0,
      reachedFinalDay: reachedFinalDay,
    );
  }

  group('levelAccessFor', () {
    test('opens the first level from the start', () {
      final access = levelAccessFor(
        levelNumber: testLevelNumber,
        content: content,
        progress: const PlayerProgress(),
        unlockAllLevels: false,
      );

      expect(access, isA<LevelPlayable>());
    });

    test('locks the next level until the previous one reaches its last day', () {
      final access = levelAccessFor(
        levelNumber: _secondLevelNumber,
        content: content,
        progress: finishedFirstLevel(reachedFinalDay: false),
        unlockAllLevels: false,
      );

      expect(access, isA<LevelLocked>());
      final locked = access as LevelLocked;
      expect(locked.previousLevelNumber, testLevelNumber);
      expect(locked.requiredDay, _firstLevelDays);
    });

    test('opens the next level after the last day, whatever the ending', () {
      final access = levelAccessFor(
        levelNumber: _secondLevelNumber,
        content: content,
        progress: finishedFirstLevel(reachedFinalDay: true),
        unlockAllLevels: false,
      );

      expect(access, isA<LevelPlayable>());
    });

    test('shows a level without content as being prepared once it would be open', () {
      final onlyFirstLevel = _bundleWithLevels([firstLevel]);

      expect(
        levelAccessFor(
          levelNumber: _secondLevelNumber,
          content: onlyFirstLevel,
          progress: finishedFirstLevel(reachedFinalDay: true),
          unlockAllLevels: false,
        ),
        isA<LevelInPreparation>(),
      );
      expect(
        levelAccessFor(
          levelNumber: _thirdLevelNumber,
          content: onlyFirstLevel,
          progress: finishedFirstLevel(reachedFinalDay: true),
          unlockAllLevels: false,
        ),
        isA<LevelInPreparation>(),
      );
    });
  });
}
