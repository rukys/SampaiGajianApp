import 'package:sampai_gajian/core/content/ending_rules.dart';
import 'package:sampai_gajian/core/content/ending_type.dart';
import 'package:sampai_gajian/core/engine/debt_ledger.dart';
import 'package:sampai_gajian/core/engine/ending_evaluation.dart';
import 'package:sampai_gajian/core/engine/game_state.dart';
import 'package:sampai_gajian/core/engine/player_stats.dart';
import 'package:test/test.dart';

import '../test_content.dart';

const _rules = EndingRules(
  nearZeroMoneyMaxRupiah: testNearZeroMoneyRupiah,
  debtLimitRupiah: testDebtLimitRupiah,
  badDebtOverdueDays: testBadDebtOverdueDays,
);
const _daysPerRun = 7;

GameState _stateOnDay(int dayNumber, {int moneyRupiah = 500000, int mood = 50, int family = 50}) {
  return testState(
    dayNumber: dayNumber,
    stats: PlayerStats(moneyRupiah: moneyRupiah, energy: 50, mood: mood, relationships: family),
  );
}

DebtLedger _ledgerTakenOn(int dayNumber) {
  return const DebtLedger()
      .takeLoan(
        product: testLoanProduct(),
        dayNumber: dayNumber,
        ratePerMillionPerDay: testLoanRatePerMillionPerDay,
        lateFeeRatePerMillionPerDay: testLateFeeRatePerMillionPerDay,
      )
      .ledger;
}

EndingType? _endingFor(GameState state) {
  return endingAtDayEndOrNull(state: state, rules: _rules, daysPerRun: _daysPerRun);
}

void main() {
  test('no ending before the last day while mood and family hold', () {
    expect(_endingFor(_stateOnDay(3)), isNull);
  });

  test('mood at zero ends the run with burnout on any day', () {
    expect(_endingFor(_stateOnDay(2, mood: 0)), EndingType.burnout);
  });

  test('family at zero ends the run with estranged family', () {
    expect(_endingFor(_stateOnDay(2, family: 0)), EndingType.estrangedFamily);
  });

  test('burnout wins when mood and family hit zero together', () {
    expect(_endingFor(_stateOnDay(2, mood: 0, family: 0)), EndingType.burnout);
  });

  test('money left and no debt on the last day is secure', () {
    expect(_endingFor(_stateOnDay(_daysPerRun)), EndingType.secure);
  });

  test('money near zero on the last day is getting by', () {
    expect(_endingFor(_stateOnDay(_daysPerRun, moneyRupiah: 0)), EndingType.gettingBy);
    expect(
      _endingFor(_stateOnDay(_daysPerRun, moneyRupiah: testNearZeroMoneyRupiah)),
      EndingType.gettingBy,
    );
  });

  test('negative money on the last day is in debt even without a loan', () {
    expect(_endingFor(_stateOnDay(_daysPerRun, moneyRupiah: -1)), EndingType.inDebt);
  });

  test('a debt that is not bad yet is getting by', () {
    final state = _stateOnDay(_daysPerRun).copyWith(debtLedger: _ledgerTakenOn(_daysPerRun - 1));
    expect(_endingFor(state), EndingType.gettingBy);
  });

  test('a debt overdue for the bad debt limit is in debt', () {
    final dueDay = _daysPerRun - testBadDebtOverdueDays;
    final state = _stateOnDay(_daysPerRun)
        .copyWith(debtLedger: _ledgerTakenOn(dueDay - testLoanTenorDays));
    expect(_endingFor(state), EndingType.inDebt);
  });

  test('total debt above the limit is in debt', () {
    var ledger = const DebtLedger();
    for (var loanIndex = 0; loanIndex < 3; loanIndex++) {
      ledger = ledger
          .takeLoan(
            product: testLoanProduct(),
            dayNumber: _daysPerRun - 1,
            ratePerMillionPerDay: testLoanRatePerMillionPerDay,
            lateFeeRatePerMillionPerDay: testLateFeeRatePerMillionPerDay,
          )
          .ledger;
    }
    final state = _stateOnDay(_daysPerRun).copyWith(debtLedger: ledger);
    expect(_endingFor(state), EndingType.inDebt);
  });
}
