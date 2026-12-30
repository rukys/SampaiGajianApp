@TestOn('vm')
library;

import 'package:sampai_gajian/core/engine/run_start.dart';
import 'package:sampai_gajian/core/engine/game_state.dart';
import 'package:sampai_gajian/features/menu/city/resident_portrait.dart';
import 'package:test/test.dart';

import '../../tool/src/content_check.dart';
import '../tool/directory_bundle.dart';

void main() {
  final content = bundleFromDirectory(defaultContentRootPath);
  final [firstLevel, secondLevel, thirdLevel] = content.levels;

  GameState startedRun() {
    return (startRun(content: content, levelId: secondLevel.id, seed: 1) as RunStarted).state;
  }

  test('a new player sees the character of the first level', () {
    expect(
      residentPortrait(content: content, savedRun: null, lastPlayedLevelId: null),
      firstLevel.portrait,
    );
  });

  test('without a saved run the last played character stands in the city', () {
    expect(
      residentPortrait(content: content, savedRun: null, lastPlayedLevelId: thirdLevel.id.value),
      thirdLevel.portrait,
    );
  });

  test('a saved run shows its own character in the condition the player left', () {
    final state = startedRun();
    final exhausted = state.copyWith(stats: state.stats.copyWith(energy: 5));
    expect(
      residentPortrait(
        content: content,
        savedRun: exhausted,
        lastPlayedLevelId: firstLevel.id.value,
      ),
      secondLevel.expressions?.sick,
    );
  });
}
