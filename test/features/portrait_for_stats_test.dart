import 'package:sampai_gajian/core/content/character_expressions.dart';
import 'package:sampai_gajian/core/engine/player_stats.dart';
import 'package:sampai_gajian/features/day/character_condition.dart';
import 'package:sampai_gajian/features/day/portrait_for_stats.dart';
import 'package:test/test.dart';

import '../core/test_content.dart';

const _neutral = 'characters/test_neutral';
const _expressions = CharacterExpressions(
  happy: 'characters/test_happy',
  stressed: 'characters/test_stressed',
  sick: 'characters/test_sick',
);

PlayerStats _stats({required int energy, required int mood}) {
  return PlayerStats(moneyRupiah: 0, energy: energy, mood: mood, relationships: 50);
}

void main() {
  final level = testLevel().copyWith(portrait: _neutral, expressions: _expressions);

  test('ordinary stats show the neutral portrait', () {
    expect(portraitForStats(level, _stats(energy: 60, mood: 60)), _neutral);
  });

  test('low energy shows the sick portrait, even with a high mood', () {
    expect(portraitForStats(level, _stats(energy: sickMaxEnergy, mood: 90)), _expressions.sick);
  });

  test('a low mood shows the stressed portrait', () {
    expect(
      portraitForStats(level, _stats(energy: 60, mood: stressedMaxMood)),
      _expressions.stressed,
    );
  });

  test('a high mood shows the happy portrait only with enough energy', () {
    expect(portraitForStats(level, _stats(energy: 60, mood: happyMinMood)), _expressions.happy);
    expect(
      portraitForStats(level, _stats(energy: happyMinEnergy - 1, mood: happyMinMood)),
      _neutral,
    );
  });

  test('a level without expressions keeps its portrait', () {
    final plainLevel = testLevel().copyWith(portrait: _neutral);
    expect(portraitForStats(plainLevel, _stats(energy: 0, mood: 0)), _neutral);
  });
}
