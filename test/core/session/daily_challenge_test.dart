import 'dart:convert';

import 'package:sampai_gajian/core/content/content_ids.dart';
import 'package:sampai_gajian/core/save/run_save.dart';
import 'package:sampai_gajian/core/session/active_run.dart';
import 'package:sampai_gajian/core/session/daily_challenge.dart';
import 'package:sampai_gajian/core/session/player_progress.dart';
import 'package:sampai_gajian/core/session/run_advance.dart';
import 'package:test/test.dart';

import '../test_content.dart';

const _today = ChallengeDate(year: 2027, month: 1, day: 2);
const _yesterday = ChallengeDate(year: 2027, month: 1, day: 1);
const _farFuture = ChallengeDate(year: 2040, month: 1, day: 1);

DailyChallengeResult _result({
  ChallengeDate date = _today,
  LevelId levelId = testLevelId,
  int stars = 2,
  int finalMoneyRupiah = 50000,
  int outstandingDebtRupiah = 0,
}) {
  return DailyChallengeResult(
    date: date,
    levelId: levelId.value,
    stars: stars,
    finalMoneyRupiah: finalMoneyRupiah,
    outstandingDebtRupiah: outstandingDebtRupiah,
  );
}

PlayerProgress _progressWith(List<DailyChallengeResult> results) {
  return results.fold(
    const PlayerProgress(),
    (progress, result) => progress.withDailyChallengeResult(result, today: _today),
  );
}

void main() {
  group('ChallengeDate', () {
    test('ignores the time of day', () {
      expect(ChallengeDate.fromClock(DateTime(2027, 1, 2, 0, 1)), _today);
      expect(ChallengeDate.fromClock(DateTime(2027, 1, 2, 23, 59)), _today);
    });

    test('gives the same seed for the same day and level, and another one otherwise', () {
      final level = testLevel();
      final nextLevel = level.copyWith(number: level.number + 1);

      expect(_today.seedFor(level), _today.seedFor(level));
      expect(_today.seedFor(level), isNot(_yesterday.seedFor(level)));
      expect(_today.seedFor(level), isNot(_today.seedFor(nextLevel)));
    });
  });

  group('the best result of today', () {
    test('keeps more stars over more money', () {
      final progress = _progressWith([
        _result(stars: 3, finalMoneyRupiah: 1000),
        _result(stars: 2, finalMoneyRupiah: 900000),
      ]);

      expect(progress.dailyChallengeResultOrNull(_today, testLevelId)?.stars, 3);
    });

    test('compares money without debt when the stars are equal', () {
      final progress = _progressWith([
        _result(finalMoneyRupiah: 300000, outstandingDebtRupiah: 290000),
        _result(finalMoneyRupiah: 50000),
      ]);

      expect(progress.dailyChallengeResultOrNull(_today, testLevelId)?.finalMoneyRupiah, 50000);
    });

    test('keeps one result per level', () {
      const otherLevelId = LevelId('other_level');
      final progress = _progressWith([_result(), _result(levelId: otherLevelId, stars: 1)]);

      expect(progress.dailyChallengeResultOrNull(_today, testLevelId)?.stars, 2);
      expect(progress.dailyChallengeResultOrNull(_today, otherLevelId)?.stars, 1);
    });

    test('finishing the challenge of yesterday after midnight keeps the result of today', () {
      final progress = _progressWith([_result(stars: 3), _result(date: _yesterday, stars: 1)]);

      expect(progress.dailyChallengeResultOrNull(_today, testLevelId)?.stars, 3);
    });

    test('a result from a wrong future clock does not block today', () {
      final progress = _progressWith([_result(date: _farFuture, stars: 3), _result(stars: 1)]);

      expect(progress.dailyChallengeResultOrNull(_today, testLevelId)?.stars, 1);
      expect(progress.dailyChallengeResults, hasLength(1));
    });

    test('survives saving', () {
      final progress = _progressWith([_result()]);
      final json = jsonDecode(jsonEncode(progress.toJson())) as Map<String, Object?>;

      expect(PlayerProgress.fromJson(json), progress);
    });
  });

  group('a run of the daily challenge', () {
    ActiveRun? startRun({ChallengeDate? challengeDate}) => startActiveRun(
      content: testBundle(),
      levelId: testLevelId,
      seed: _today.seedFor(testLevel()),
      challengeDate: challengeDate,
    );

    test('remembers its date in the save', () {
      final save = startRun(challengeDate: _today)?.toSave(contentFingerprint: 1);
      final json = jsonDecode(jsonEncode(save?.toJson())) as Map<String, Object?>;

      expect(RunSave.fromJson(json).challengeDate, _today);
    });

    test('a save from before the challenge existed still loads', () {
      final save = startRun()?.toSave(contentFingerprint: 1);
      final json = jsonDecode(jsonEncode(save?.toJson())) as Map<String, Object?>
        ..remove('challenge_date');

      expect(RunSave.fromJson(json).challengeDate, isNull);
    });
  });
}
