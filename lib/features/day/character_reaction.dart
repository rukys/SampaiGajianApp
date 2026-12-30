import '../../core/engine/player_stats.dart';

const smallestFeltChange = 5;

enum CharacterReaction { hop, slump }

CharacterReaction? reactionToChange({
  required PlayerStats before,
  required PlayerStats after,
  required bool involvesTemptation,
}) {
  final change = _wellbeingOf(after) - _wellbeingOf(before);
  if (change <= -smallestFeltChange) {
    return CharacterReaction.slump;
  }
  return change >= smallestFeltChange && !involvesTemptation ? CharacterReaction.hop : null;
}

int _wellbeingOf(PlayerStats stats) => stats.energy + stats.mood + stats.relationships;
