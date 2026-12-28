import 'debt.dart';
import 'debt_ledger.dart';
import 'run_log_entry.dart';

class DebtLedgerChange {
  const DebtLedgerChange({
    required this.ledger,
    this.moneyChangeRupiah = 0,
    this.newlyMissedDebts = const [],
    this.logEntries = const [],
  });

  final DebtLedger ledger;
  final int moneyChangeRupiah;
  final List<Debt> newlyMissedDebts;
  final List<RunLogEntry> logEntries;
}
