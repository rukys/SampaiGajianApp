import '../content/investment_scheme.dart';
import 'game_state.dart';
import 'investment.dart';
import 'run_log_entry.dart';

List<Investment> investmentsAfterDeposit({
  required List<Investment> investments,
  required InvestmentScheme scheme,
  required int dayNumber,
}) {
  final isAlreadyInvested = investments.any((investment) => investment.schemeId == scheme.id);
  if (!isAlreadyInvested) {
    return [...investments, Investment.startedOn(dayNumber, scheme)];
  }
  return [
    for (final investment in investments)
      if (investment.schemeId == scheme.id)
        investment.copyWith(depositedRupiah: investment.depositedRupiah + scheme.depositRupiah)
      else
        investment,
  ];
}

GameState withCollapsedInvestmentsRemoved(GameState state, List<RunLogEntry> logEntries) {
  final remainingInvestments = <Investment>[];
  for (final investment in state.investments) {
    if (investment.hasCollapsedOn(state.dayNumber)) {
      logEntries.add(
        RunLogEntry.investmentCollapsed(
          dayNumber: state.dayNumber,
          schemeId: investment.schemeId,
          lostRupiah: investment.depositedRupiah,
        ),
      );
    } else {
      remainingInvestments.add(investment);
    }
  }
  return state.copyWith(investments: remainingInvestments);
}
