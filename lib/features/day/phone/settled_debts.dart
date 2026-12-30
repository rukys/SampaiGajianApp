import '../../../core/content/content_bundle.dart';
import '../../../core/engine/run_log_entry.dart';
import '../../../core/session/active_run.dart';

typedef SettledDebt = ({int debtNumber, String lenderName, int amountRupiah});

Map<int, String> lenderNamesByDebtNumber(ActiveRun run, ContentBundle content) {
  return {
    for (final entry in run.logEntries.whereType<LoanTaken>())
      entry.debtNumber:
          content.loanProductOrNull(entry.loanProductId)?.lenderName ?? entry.loanProductId.value,
  };
}

List<SettledDebt> debtsSettledToday(ActiveRun run, ContentBundle content) {
  final openDebtNumbers = {for (final debt in run.state.debtLedger.debts) debt.debtNumber};
  final lenderNames = lenderNamesByDebtNumber(run, content);
  return [
    for (final entry in run.logEntries.whereType<DebtRepaid>())
      if (entry.dayNumber == run.state.dayNumber &&
          entry.remainingInstallments == 0 &&
          !openDebtNumbers.contains(entry.debtNumber))
        (
          debtNumber: entry.debtNumber,
          lenderName: lenderNames[entry.debtNumber] ?? '',
          amountRupiah: entry.amountRupiah,
        ),
  ];
}
