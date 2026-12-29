import '../../core/content/level_definition.dart';
import '../../core/engine/player_stats.dart';

const sickMaxEnergy = 30;
const stressedMaxMood = 40;
const happyMinMood = 80;
const happyMinEnergy = 50;

String? portraitForStats(LevelDefinition level, PlayerStats stats) {
  final expressions = level.expressions;
  if (expressions == null) {
    return level.portrait;
  }
  if (stats.energy <= sickMaxEnergy) {
    return expressions.sick;
  }
  if (stats.mood <= stressedMaxMood) {
    return expressions.stressed;
  }
  if (stats.mood >= happyMinMood && stats.energy >= happyMinEnergy) {
    return expressions.happy;
  }
  return level.portrait;
}
