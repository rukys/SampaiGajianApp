import '../content/ending_rules.dart';
import '../content/ending_type.dart';
import 'game_state.dart';
import 'player_stats.dart';

EndingType? endingAtDayEndOrNull({
  required GameState state,
  required EndingRules rules,
  required int daysPerRun,
}) {
  if (state.stats.mood <= minStatValue) {
    return EndingType.burnout;
  }
  if (state.stats.relationships <= minStatValue) {
    return EndingType.estrangedFamily;
  }
  if (state.dayNumber < daysPerRun) {
    return null;
  }
  return finalEndingFor(state, rules);
}

EndingType finalEndingFor(GameState state, EndingRules rules) {
  final ledger = state.debtLedger;
  final hasBadDebt = ledger.debts.any(
    (debt) => debt.daysOverdueOn(state.dayNumber) >= rules.badDebtOverdueDays,
  );
  final isMoneyNegative = state.stats.moneyRupiah < 0;
  if (hasBadDebt || isMoneyNegative || ledger.totalOutstandingRupiah > rules.debtLimitRupiah) {
    return EndingType.inDebt;
  }
  if (ledger.hasDebts || state.stats.moneyRupiah <= rules.nearZeroMoneyMaxRupiah) {
    return EndingType.gettingBy;
  }
  return EndingType.secure;
}
