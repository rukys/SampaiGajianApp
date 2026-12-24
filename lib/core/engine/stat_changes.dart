import '../content/stat_effects.dart';
import 'player_stats.dart';

class StatChange {
  const StatChange({required this.stats, required this.appliedEffects});

  final PlayerStats stats;
  final StatEffects appliedEffects;
}

StatChange applyStatEffects(PlayerStats stats, StatEffects effects) {
  final changedStats = stats.copyWith(
    moneyRupiah: stats.moneyRupiah + effects.moneyRupiah,
    energy: clampStat(stats.energy + effects.energy),
    mood: clampStat(stats.mood + effects.mood),
    relationships: clampStat(stats.relationships + effects.relationships),
    gamblingAddiction: clampStat(stats.gamblingAddiction + effects.gamblingAddiction),
  );
  return StatChange(
    stats: changedStats,
    appliedEffects: StatEffects(
      moneyRupiah: effects.moneyRupiah,
      energy: changedStats.energy - stats.energy,
      mood: changedStats.mood - stats.mood,
      relationships: changedStats.relationships - stats.relationships,
      gamblingAddiction: changedStats.gamblingAddiction - stats.gamblingAddiction,
    ),
  );
}

List<String> flagsAfterChange({
  required List<String> currentFlags,
  required List<String> flagsToSet,
  required List<String> flagsToClear,
}) {
  final changedFlags = {...currentFlags, ...flagsToSet}..removeAll(flagsToClear);
  return changedFlags.toList()..sort();
}
