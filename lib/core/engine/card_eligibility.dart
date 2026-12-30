import '../content/event_card.dart';
import '../content/event_conditions.dart';
import '../content/level_definition.dart';
import 'game_state.dart';
import 'player_stats.dart';

bool isCardDrawable(EventCard card, GameState state, LevelDefinition level) {
  return !card.followUpOnly &&
      card.weight > 0 &&
      card.phase == state.phase &&
      card.levels.contains(level.number) &&
      !state.drawnTodayEventIds.contains(card.id) &&
      !state.pendingEventIds.contains(card.id) &&
      _hasOccurrencesLeft(card, state) &&
      areConditionsMetNow(card.conditions, state);
}

bool _hasOccurrencesLeft(EventCard card, GameState state) {
  final maxOccurrences = card.conditions.maxOccurrences;
  return maxOccurrences == null || state.occurrencesOf(card.id) < maxOccurrences;
}

bool areConditionsMetNow(EventConditions conditions, GameState state) {
  return _isDayInRange(conditions, state.dayNumber) &&
      _areFlagsMet(conditions, state) &&
      _areStatsInRange(conditions, state.stats) &&
      _isOverdueDebtMet(conditions, state);
}

bool _isDayInRange(EventConditions conditions, int dayNumber) {
  return _isAtLeast(dayNumber, conditions.minDay) && _isAtMost(dayNumber, conditions.maxDay);
}

bool _areFlagsMet(EventConditions conditions, GameState state) {
  return conditions.requiresFlags.every(state.hasFlag) &&
      !conditions.excludesFlags.any(state.hasFlag);
}

bool _areStatsInRange(EventConditions conditions, PlayerStats stats) {
  return _isAtLeast(stats.moneyRupiah, conditions.minMoneyRupiah) &&
      _isAtMost(stats.moneyRupiah, conditions.maxMoneyRupiah) &&
      _isAtLeast(stats.energy, conditions.minEnergy) &&
      _isAtMost(stats.energy, conditions.maxEnergy) &&
      _isAtLeast(stats.mood, conditions.minMood) &&
      _isAtMost(stats.mood, conditions.maxMood) &&
      _isAtLeast(stats.relationships, conditions.minRelationships) &&
      _isAtMost(stats.relationships, conditions.maxRelationships) &&
      _isAtLeast(stats.gamblingAddiction, conditions.minGamblingAddiction) &&
      _isCreditScoreAtLeast(stats.creditScore, conditions.minCreditScore) &&
      _isCreditScoreAtMost(stats.creditScore, conditions.maxCreditScore);
}

bool _isOverdueDebtMet(EventConditions conditions, GameState state) {
  final requiredType = conditions.requiresOverdueDebtType;
  return requiredType == null ||
      state.debtLedger.debts.any((debt) => debt.type == requiredType && debt.hasMissedPayment);
}

bool _isCreditScoreAtLeast(int? creditScore, int? minCreditScore) {
  if (minCreditScore == null) {
    return true;
  }
  return creditScore != null && creditScore >= minCreditScore;
}

bool _isCreditScoreAtMost(int? creditScore, int? maxCreditScore) {
  return creditScore == null || _isAtMost(creditScore, maxCreditScore);
}

bool _isAtLeast(int value, int? minimum) => minimum == null || value >= minimum;

bool _isAtMost(int value, int? maximum) => maximum == null || value <= maximum;
