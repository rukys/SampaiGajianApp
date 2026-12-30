import 'package:freezed_annotation/freezed_annotation.dart';

import '../content/loan_product.dart';
import 'debt.dart';
import 'debt_ledger_change.dart';
import 'money.dart';
import 'run_log_entry.dart';

part 'debt_ledger.freezed.dart';
part 'debt_ledger.g.dart';

@freezed
abstract class DebtLedger with _$DebtLedger {
  const DebtLedger._();

  const factory DebtLedger({@Default(<Debt>[]) List<Debt> debts, @Default(1) int nextDebtNumber}) =
      _DebtLedger;

  factory DebtLedger.fromJson(Map<String, Object?> json) => _$DebtLedgerFromJson(json);

  bool get hasDebts => debts.isNotEmpty;

  int get totalOutstandingRupiah =>
      debts.fold<int>(0, (total, debt) => total + debt.outstandingRupiah);

  DebtLedgerChange takeLoan({
    required LoanProduct product,
    required int dayNumber,
    required int ratePerMillionPerDay,
    required int lateFeeRatePerMillionPerDay,
  }) {
    final debt = Debt(
      debtNumber: nextDebtNumber,
      loanProductId: product.id,
      type: product.type,
      lenderName: product.lenderName,
      principalRupiah: product.principalRupiah,
      ratePerMillionPerDay: ratePerMillionPerDay,
      lateFeeRatePerMillionPerDay: lateFeeRatePerMillionPerDay,
      takenDay: dayNumber,
      dueDay: dayNumber + product.installmentIntervalDays,
      remainingInstallments: product.installmentCount,
      installmentIntervalDays: product.installmentIntervalDays,
    );
    final receivedRupiah = product.principalRupiah - product.upfrontFeeRupiah;
    return DebtLedgerChange(
      ledger: copyWith(debts: [...debts, debt], nextDebtNumber: nextDebtNumber + 1),
      moneyChangeRupiah: receivedRupiah,
      logEntries: [
        RunLogEntry.loanTaken(
          dayNumber: dayNumber,
          debtNumber: debt.debtNumber,
          loanProductId: product.id,
          temptationType: product.type,
          principalRupiah: product.principalRupiah,
          receivedRupiah: receivedRupiah,
        ),
      ],
    );
  }

  DebtLedgerChange accrueChargesForDay(int dayNumber) {
    final logEntries = <RunLogEntry>[];
    final chargedDebts = [for (final debt in debts) _chargeDebtForDay(debt, dayNumber, logEntries)];
    return DebtLedgerChange(
      ledger: copyWith(debts: chargedDebts),
      logEntries: logEntries,
    );
  }

  Debt? get nextDueDebtOrNull {
    Debt? nextDebt;
    for (final debt in debts) {
      if (nextDebt == null || debt.dueDay < nextDebt.dueDay) {
        nextDebt = debt;
      }
    }
    return nextDebt;
  }

  DebtLedgerChange repayEarly({required Debt debt, required int dayNumber}) {
    return DebtLedgerChange(
      ledger: copyWith(
        debts: [
          for (final openDebt in debts)
            if (openDebt.debtNumber != debt.debtNumber)
              openDebt
            else if (!openDebt.isLastInstallment)
              openDebt.afterInstallmentPaid(),
        ],
      ),
      moneyChangeRupiah: -debt.amountDueRupiah,
      logEntries: [_repaidEntry(debt, dayNumber)],
    );
  }

  DebtLedgerChange settleDueDebts({required int dayNumber, required int availableMoneyRupiah}) {
    var remainingMoneyRupiah = availableMoneyRupiah;
    final newlyMissedDebts = <Debt>[];
    final remainingDebts = <Debt>[];
    final logEntries = <RunLogEntry>[];
    for (final debt in debts) {
      Debt? openDebt = debt;
      while (openDebt != null &&
          openDebt.dueDay <= dayNumber &&
          remainingMoneyRupiah >= openDebt.amountDueRupiah) {
        remainingMoneyRupiah -= openDebt.amountDueRupiah;
        logEntries.add(_repaidEntry(openDebt, dayNumber));
        openDebt = openDebt.isLastInstallment ? null : openDebt.afterInstallmentPaid();
      }
      if (openDebt == null) {
        continue;
      }
      if (openDebt.dueDay > dayNumber || openDebt.hasMissedPayment) {
        remainingDebts.add(openDebt);
        continue;
      }
      final missedDebt = openDebt.copyWith(hasMissedPayment: true);
      newlyMissedDebts.add(missedDebt);
      remainingDebts.add(missedDebt);
      logEntries.add(_missedEntry(missedDebt, dayNumber));
    }
    return DebtLedgerChange(
      ledger: copyWith(debts: remainingDebts),
      moneyChangeRupiah: remainingMoneyRupiah - availableMoneyRupiah,
      newlyMissedDebts: newlyMissedDebts,
      logEntries: logEntries,
    );
  }

  static Debt _chargeDebtForDay(Debt debt, int dayNumber, List<RunLogEntry> logEntries) {
    final interestRupiah = dailyInterestRupiah(
      principalRupiah: debt.principalRupiah,
      ratePerMillionPerDay: debt.ratePerMillionPerDay,
    );
    final lateFeeRupiah = debt.isOverdueOn(dayNumber)
        ? ratePortionRupiah(
            amountRupiah: debt.principalRupiah,
            ratePerMillion: debt.lateFeeRatePerMillionPerDay,
          )
        : 0;
    if (interestRupiah > 0) {
      logEntries.add(
        RunLogEntry.interestCharged(
          dayNumber: dayNumber,
          debtNumber: debt.debtNumber,
          amountRupiah: interestRupiah,
        ),
      );
    }
    if (lateFeeRupiah > 0) {
      logEntries.add(
        RunLogEntry.lateFeeCharged(
          dayNumber: dayNumber,
          debtNumber: debt.debtNumber,
          amountRupiah: lateFeeRupiah,
        ),
      );
    }
    return debt.copyWith(
      interestRupiah: debt.interestRupiah + interestRupiah,
      lateFeeRupiah: debt.lateFeeRupiah + lateFeeRupiah,
    );
  }

  static RunLogEntry _repaidEntry(Debt debt, int dayNumber) {
    return RunLogEntry.debtRepaid(
      dayNumber: dayNumber,
      debtNumber: debt.debtNumber,
      amountRupiah: debt.amountDueRupiah,
      remainingInstallments: debt.remainingInstallments - 1,
    );
  }

  static RunLogEntry _missedEntry(Debt debt, int dayNumber) {
    return RunLogEntry.debtPaymentMissed(
      dayNumber: dayNumber,
      debtNumber: debt.debtNumber,
      amountDueRupiah: debt.amountDueRupiah,
    );
  }
}
