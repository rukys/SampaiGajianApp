import 'debt_ledger.dart';
import 'run_log_entry.dart';

class DebtLedgerChange {
  const DebtLedgerChange({
    required this.ledger,
    this.moneyChangeRupiah = 0,
    this.newlyMissedDebtCount = 0,
    this.logEntries = const [],
  });

  final DebtLedger ledger;
  final int moneyChangeRupiah;
  final int newlyMissedDebtCount;
  final List<RunLogEntry> logEntries;
}
