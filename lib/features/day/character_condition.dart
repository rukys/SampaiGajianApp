import '../../core/engine/player_stats.dart';
import '../../l10n/generated/app_localizations.dart';

const sickMaxEnergy = 30;
const stressedMaxMood = 40;
const happyMinMood = 80;
const happyMinEnergy = 50;

enum CharacterCondition { happy, calm, stressed, sick }

CharacterCondition conditionForStats(PlayerStats stats) {
  if (stats.energy <= sickMaxEnergy) {
    return CharacterCondition.sick;
  }
  if (stats.mood <= stressedMaxMood) {
    return CharacterCondition.stressed;
  }
  if (stats.mood >= happyMinMood && stats.energy >= happyMinEnergy) {
    return CharacterCondition.happy;
  }
  return CharacterCondition.calm;
}

String greetingFor(CharacterCondition condition, AppLocalizations strings) {
  return switch (condition) {
    CharacterCondition.happy => strings.greetingHappy,
    CharacterCondition.calm => strings.greetingCalm,
    CharacterCondition.stressed => strings.greetingStressed,
    CharacterCondition.sick => strings.greetingSick,
  };
}
