import 'package:sampai_gajian/core/content/day_phase.dart';
import 'package:sampai_gajian/core/content/day_plan.dart';
import 'package:sampai_gajian/core/engine/day_cycle.dart';
import 'package:sampai_gajian/core/engine/debt_ledger.dart';
import 'package:sampai_gajian/core/engine/player_stats.dart';
import 'package:sampai_gajian/core/engine/run_log_entry.dart';
import 'package:sampai_gajian/core/rng/run_rng.dart';
import 'package:test/test.dart';

import '../test_content.dart';

const _takenDay = 2;

DebtLedger _ledgerWithLoan() {
  return const DebtLedger()
      .takeLoan(
        product: testLoanProduct(),
        dayNumber: _takenDay,
        ratePerMillionPerDay: testLoanRatePerMillionPerDay,
        lateFeeRatePerMillionPerDay: testLateFeeRatePerMillionPerDay,
      )
      .ledger;
}

void main() {
  test('taking a loan numbers the debt and sets its due day', () {
    final change = const DebtLedger().takeLoan(
      product: testLoanProduct(),
      dayNumber: _takenDay,
      ratePerMillionPerDay: testLoanRatePerMillionPerDay,
      lateFeeRatePerMillionPerDay: testLateFeeRatePerMillionPerDay,
    );
    expect(change.moneyChangeRupiah, testLoanPrincipalRupiah - testLoanFeeRupiah);
    expect(change.ledger.debts.single.debtNumber, 1);
    expect(change.ledger.nextDebtNumber, 2);
    expect(change.ledger.debts.single.dueDay, _takenDay + testLoanTenorDays);
    expect(change.ledger.totalOutstandingRupiah, testLoanPrincipalRupiah);
  });

  test('interest accrues every day on the principal', () {
    final change = _ledgerWithLoan().accrueChargesForDay(_takenDay + 1);
    expect(change.ledger.debts.single.interestRupiah, 4000);
    expect(change.logEntries.whereType<InterestCharged>().single.amountRupiah, 4000);
    expect(change.logEntries.whereType<LateFeeCharged>(), isEmpty);
  });

  test('a late fee is added only after the due day', () {
    final dueDay = _takenDay + testLoanTenorDays;
    final onDueDay = _ledgerWithLoan().accrueChargesForDay(dueDay);
    final afterDueDay = onDueDay.ledger.accrueChargesForDay(dueDay + 1);
    expect(onDueDay.ledger.debts.single.lateFeeRupiah, 0);
    expect(afterDueDay.ledger.debts.single.lateFeeRupiah, 10000);
    expect(afterDueDay.ledger.debts.single.interestRupiah, 8000);
  });

  test('a due debt is repaid in full when there is enough money', () {
    final change = _ledgerWithLoan().settleDueDebts(
      dayNumber: _takenDay + testLoanTenorDays,
      availableMoneyRupiah: 1500000,
    );
    expect(change.ledger.hasDebts, isFalse);
    expect(change.moneyChangeRupiah, -testLoanPrincipalRupiah);
    expect(change.logEntries.whereType<DebtRepaid>().single.amountRupiah, testLoanPrincipalRupiah);
  });

  test('a debt that is not due yet is left alone', () {
    final change = _ledgerWithLoan().settleDueDebts(
      dayNumber: _takenDay,
      availableMoneyRupiah: 5000000,
    );
    expect(change.ledger.debts, hasLength(1));
    expect(change.moneyChangeRupiah, 0);
  });

  test('a missed payment is counted once and money is not touched', () {
    final dueDay = _takenDay + testLoanTenorDays;
    final firstMiss = _ledgerWithLoan().settleDueDebts(
      dayNumber: dueDay,
      availableMoneyRupiah: 100000,
    );
    final secondNight = firstMiss.ledger.settleDueDebts(
      dayNumber: dueDay + 1,
      availableMoneyRupiah: 100000,
    );
    expect(firstMiss.newlyMissedDebts, hasLength(1));
    expect(firstMiss.moneyChangeRupiah, 0);
    expect(firstMiss.ledger.debts.single.hasMissedPayment, isTrue);
    expect(secondNight.newlyMissedDebts, isEmpty);
  });

  test('late payment raises credit score by one', () {
    final level = testLevel(dayPlan: const DayPlan());
    final content = testBundle(level: level);
    final state = testState(
      dayNumber: _takenDay + testLoanTenorDays,
      stats: const PlayerStats(
        moneyRupiah: 0,
        energy: 50,
        mood: 50,
        relationships: 50,
        creditScore: 1,
      ),
    ).copyWith(debtLedger: _ledgerWithLoan());
    final night = enterPhase(
      state: state,
      phase: DayPhase.night,
      content: content,
      level: level,
      rng: RunRng.fromSeed(1),
    );
    expect(night.state.stats.creditScore, 2);
    expect(night.logEntries.whereType<DebtPaymentMissed>(), hasLength(1));
    expect(night.logEntries.whereType<CreditScoreChanged>().single.previousScore, 1);
  });

  test('credit score never goes past the worst score', () {
    final level = testLevel(dayPlan: const DayPlan());
    final content = testBundle(level: level);
    final state = testState(
      dayNumber: _takenDay + testLoanTenorDays,
      stats: const PlayerStats(
        moneyRupiah: 0,
        energy: 50,
        mood: 50,
        relationships: 50,
        creditScore: 5,
      ),
    ).copyWith(debtLedger: _ledgerWithLoan());
    final night = enterPhase(
      state: state,
      phase: DayPhase.night,
      content: content,
      level: level,
      rng: RunRng.fromSeed(1),
    );
    expect(night.state.stats.creditScore, 5);
    expect(night.logEntries.whereType<CreditScoreChanged>(), isEmpty);
  });

  test('repaying at night takes the money from the player', () {
    final level = testLevel(dayPlan: const DayPlan());
    final content = testBundle(level: level);
    final state = testState(dayNumber: _takenDay + testLoanTenorDays)
        .copyWith(debtLedger: _ledgerWithLoan());
    final night = enterPhase(
      state: state,
      phase: DayPhase.night,
      content: content,
      level: level,
      rng: RunRng.fromSeed(1),
    );
    expect(night.state.stats.moneyRupiah, 0);
    expect(night.state.debtLedger.hasDebts, isFalse);
  });
}
