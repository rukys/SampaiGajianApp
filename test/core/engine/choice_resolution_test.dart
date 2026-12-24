import 'package:sampai_gajian/core/content/content_ids.dart';
import 'package:sampai_gajian/core/content/event_category.dart';
import 'package:sampai_gajian/core/content/follow_up.dart';
import 'package:sampai_gajian/core/content/choice.dart';
import 'package:sampai_gajian/core/content/stat_effects.dart';
import 'package:sampai_gajian/core/engine/choice_resolution.dart';
import 'package:sampai_gajian/core/engine/run_log_entry.dart';
import 'package:sampai_gajian/core/engine/scheduled_follow_up.dart';
import 'package:sampai_gajian/core/engine/step_result.dart';
import 'package:test/test.dart';

import '../test_content.dart';

StepApplied _applied(StepResult result) {
  expect(result, isA<StepApplied>());
  return result as StepApplied;
}

void main() {
  test('choice effects change stats and clamp them to 0..100', () {
    final card = testCard(
      'party',
      choices: [
        testChoice(effects: const StatEffects(moneyRupiah: -200000, mood: 80, energy: -70)),
        testChoice(),
      ],
    );
    final content = testBundle(cards: [card]);
    final result = _applied(
      resolveChoice(
        state: testState(pendingEventIds: [card.id]),
        card: card,
        choiceIndex: 0,
        content: content,
      ),
    );
    expect(result.state.stats.moneyRupiah, 800000);
    expect(result.state.stats.mood, 100);
    expect(result.state.stats.energy, 0);
    expect(result.state.pendingEventIds, isEmpty);
    final entry = result.logEntries.single as ChoiceMade;
    expect(entry.moodDelta, 50);
    expect(entry.energyDelta, -50);
    expect(entry.moneyDeltaRupiah, -200000);
    expect(entry.spendingCategory, EventCategory.food);
  });

  test('a choice can set and clear flags', () {
    final card = testCard(
      'move',
      choices: [
        testChoice(setFlags: const ['moved'], clearFlags: const ['old_room']),
        testChoice(),
      ],
    );
    final result = _applied(
      resolveChoice(
        state: testState(flags: const ['old_room'], pendingEventIds: [card.id]),
        card: card,
        choiceIndex: 0,
        content: testBundle(cards: [card]),
      ),
    );
    expect(result.state.flags, ['moved']);
  });

  test('a choice schedules its follow-up relative to today', () {
    final followUpCard = testCard('repay', followUpOnly: true, weight: 0);
    final card = testCard(
      'borrow_from_friend',
      choices: [
        const Choice(
          label: 'Pinjam',
          followUp: FollowUp(eventId: EventId('repay'), afterDays: 3),
        ),
        testChoice(),
      ],
    );
    final result = _applied(
      resolveChoice(
        state: testState(dayNumber: 4, pendingEventIds: [card.id]),
        card: card,
        choiceIndex: 0,
        content: testBundle(cards: [card, followUpCard]),
      ),
    );
    expect(result.state.scheduledFollowUps, [
      const ScheduledFollowUp(eventId: EventId('repay'), dueDay: 7),
    ]);
  });

  test('taking a loan adds a debt, pays out after the fee and sets the first credit score', () {
    final card = testCard(
      'loan_offer',
      category: EventCategory.temptation,
      choices: [
        testChoice(takeLoan: testLoanProductId),
        testChoice(),
      ],
    );
    final result = _applied(
      resolveChoice(
        state: testState(dayNumber: 2, pendingEventIds: [card.id]),
        card: card,
        choiceIndex: 0,
        content: testBundle(cards: [card]),
      ),
    );
    expect(result.state.stats.moneyRupiah, 1000000 + testLoanPrincipalRupiah - testLoanFeeRupiah);
    expect(result.state.debtLedger.debts.single.dueDay, 2 + testLoanTenorDays);
    expect(result.state.stats.creditScore, 1);
    expect(result.logEntries.whereType<LoanTaken>().single.receivedRupiah, 900000);
    expect(result.logEntries.whereType<CreditScoreChanged>().single.newScore, 1);
  });

  test('a choice index outside the card is rejected', () {
    final card = testCard('lunch');
    final result = resolveChoice(
      state: testState(pendingEventIds: [card.id]),
      card: card,
      choiceIndex: 2,
      content: testBundle(cards: [card]),
    );
    expect(result, isA<StepRejected>());
    expect((result as StepRejected).reason, StepRejection.choiceOutOfRange);
  });
}
