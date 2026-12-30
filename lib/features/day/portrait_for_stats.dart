import '../../core/content/level_definition.dart';
import '../../core/engine/player_stats.dart';
import 'character_condition.dart';

String? portraitForStats(LevelDefinition level, PlayerStats stats) {
  final expressions = level.expressions;
  if (expressions == null) {
    return level.portrait;
  }
  return switch (conditionForStats(stats)) {
    CharacterCondition.happy => expressions.happy,
    CharacterCondition.calm => level.portrait,
    CharacterCondition.stressed => expressions.stressed,
    CharacterCondition.sick => expressions.sick,
  };
}
