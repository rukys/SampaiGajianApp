import 'package:sampai_gajian/core/content/content_ids.dart';
import 'package:sampai_gajian/core/content/day_phase.dart';
import 'package:sampai_gajian/core/content/day_plan.dart';
import 'package:sampai_gajian/core/content/event_category.dart';
import 'package:sampai_gajian/core/engine/day_cycle.dart';
import 'package:sampai_gajian/core/engine/debt_ledger.dart';
import 'package:sampai_gajian/core/engine/player_stats.dart';
import 'package:sampai_gajian/core/engine/run_log_entry.dart';
import 'package:sampai_gajian/core/engine/run_start.dart';
import 'package:sampai_gajian/core/rng/run_rng.dart';
import 'package:test/test.dart';

import '../test_content.dart';

void main() {
  test('payday on day 1 adds the salary and pays fixed expenses', () {
    final content = testBundle(cards: [testCard('lunch')]);
    final start = startRun(content: content, levelId: testLevelId, seed: 1) as RunStarted;
    expect(start.state.dayNumber, paydayNumber);
    expect(start.state.stats.moneyRupiah, testSalaryRupiah - testRentRupiah);
    expect(start.logEntries.whereType<SalaryReceived>().single.amountRupiah, testSalaryRupiah);
    final expense = start.logEntries.whereType<FixedExpensePaid>().single;
    expect(expense.amountRupiah, testRentRupiah);
    expect(expense.category, EventCategory.housing);
  });

  test('a new day after payday accrues debt charges instead of paying salary', () {
    final level = testLevel(dayPlan: const DayPlan());
    final content = testBundle(level: level);
    final ledger = const DebtLedger()
        .takeLoan(
          product: testLoanProduct(),
          dayNumber: 1,
          ratePerMillionPerDay: testLoanRatePerMillionPerDay,
          lateFeeRatePerMillionPerDay: testLateFeeRatePerMillionPerDay,
        )
        .ledger;
    final day = beginDay(
      state: testState(dayNumber: 2).copyWith(debtLedger: ledger),
      content: content,
      level: level,
      rng: RunRng.fromSeed(1),
    );
    expect(day.logEntries.whereType<SalaryReceived>(), isEmpty);
    expect(day.state.debtLedger.debts.single.interestRupiah, 4000);
    expect(day.state.phase, DayPhase.morning);
  });

  test('ending the day with no energy forces the exhausted card the next morning', () {
    const exhaustedId = EventId('exhausted');
    final level = testLevel(dayPlan: const DayPlan(), exhaustedEventId: exhaustedId);
    final content = testBundle(
      level: level,
      cards: [testCard('exhausted', phase: DayPhase.morning, followUpOnly: true, weight: 0)],
    );
    final tiredState = testState(
      dayNumber: 2,
      phase: DayPhase.night,
      stats: const PlayerStats(moneyRupiah: 100000, energy: 0, mood: 50, relationships: 50),
    );
    final nextDay = finishDay(
      state: tiredState,
      content: content,
      level: level,
      rng: RunRng.fromSeed(1),
    );
    expect(nextDay.logEntries.whereType<ForcedEventScheduled>().single.dueDay, 3);
    expect(nextDay.state.dayNumber, 3);
    expect(nextDay.state.pendingEventIds, [exhaustedId]);
  });

  test('ending the last day sets the final ending', () {
    final level = testLevel(daysPerRun: 2, dayPlan: const DayPlan());
    final content = testBundle(level: level);
    final lastNight = testState(dayNumber: 2, phase: DayPhase.night);
    final result = finishDay(
      state: lastNight,
      content: content,
      level: level,
      rng: RunRng.fromSeed(1),
    );
    expect(result.state.hasEnded, isTrue);
    expect(result.logEntries.whereType<RunEnded>(), hasLength(1));
  });
}
