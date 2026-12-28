import 'package:sampai_gajian/core/content/content_ids.dart';
import 'package:sampai_gajian/core/content/ending_type.dart';
import 'package:sampai_gajian/core/session/player_progress.dart';
import 'package:test/test.dart';

const _levelOne = LevelId('level_1');
const _levelTwo = LevelId('level_2');

void main() {
  group('PlayerProgress', () {
    test('keeps the best stars of a level', () {
      final progress = const PlayerProgress()
          .withRunEnded(
            levelId: _levelOne,
            ending: EndingType.secure,
            stars: 3,
            reachedFinalDay: true,
          )
          .withRunEnded(
            levelId: _levelOne,
            ending: EndingType.inDebt,
            stars: 1,
            reachedFinalDay: true,
          );

      expect(progress.bestStarsFor(_levelOne), 3);
      expect(progress.seenEndings, [EndingType.secure, EndingType.inDebt]);
    });

    test('adds up the best stars of every level', () {
      final progress = const PlayerProgress()
          .withRunEnded(
            levelId: _levelOne,
            ending: EndingType.secure,
            stars: 3,
            reachedFinalDay: true,
          )
          .withRunEnded(
            levelId: _levelTwo,
            ending: EndingType.gettingBy,
            stars: 2,
            reachedFinalDay: true,
          );

      expect(progress.totalStars, 5);
    });

    test('counts a level as finished only when the final day was reached', () {
      final earlyEnd = const PlayerProgress().withRunEnded(
        levelId: _levelOne,
        ending: EndingType.burnout,
        stars: 0,
        reachedFinalDay: false,
      );

      expect(earlyEnd.hasFinished(_levelOne), isFalse);
      expect(
        earlyEnd
            .withRunEnded(
              levelId: _levelOne,
              ending: EndingType.burnout,
              stars: 0,
              reachedFinalDay: true,
            )
            .finishedLevelIds,
        ['level_1'],
      );
    });

    test('remembers the last level started', () {
      expect(const PlayerProgress().withLevelStarted(_levelTwo).lastPlayedLevelId, 'level_2');
    });

    test('survives a trip through JSON', () {
      final progress = const PlayerProgress().withRunEnded(
        levelId: _levelOne,
        ending: EndingType.gettingBy,
        stars: 2,
        reachedFinalDay: true,
      );

      expect(PlayerProgress.fromJson(progress.toJson()), progress);
    });
  });
}
