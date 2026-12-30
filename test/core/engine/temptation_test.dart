import 'package:sampai_gajian/core/content/content_bundle.dart';
import 'package:sampai_gajian/core/content/day_phase.dart';
import 'package:sampai_gajian/core/content/day_plan.dart';
import 'package:sampai_gajian/core/content/event_card.dart';
import 'package:sampai_gajian/core/content/event_category.dart';
import 'package:sampai_gajian/core/content/gambling_offer.dart';
import 'package:sampai_gajian/core/engine/auto_play.dart';
import 'package:sampai_gajian/core/engine/bet_settlement.dart';
import 'package:sampai_gajian/core/engine/card_draw.dart';
import 'package:sampai_gajian/core/engine/choice_resolution.dart';
import 'package:sampai_gajian/core/engine/day_cycle.dart';
import 'package:sampai_gajian/core/engine/debt_ledger.dart';
import 'package:sampai_gajian/core/engine/game_state.dart';
import 'package:sampai_gajian/core/engine/player_stats.dart';
import 'package:sampai_gajian/core/engine/run_log_entry.dart';
import 'package:sampai_gajian/core/engine/step_result.dart';
import 'package:sampai_gajian/core/rng/run_rng.dart';
import 'package:test/test.dart';

import '../test_content.dart';

const _sureWin = GamblingOffer(
  id: testGamblingOfferId,
  stakeRupiah: testStakeRupiah,
  payoutRupiah: testPayoutRupiah,
  winChancePercent: 100,
);

EventCard _betCard() {
  return testCard(
    'bet_ad',
    category: EventCategory.gambling,
    choices: [
      testChoice(label: 'Pasang', placeBet: testGamblingOfferId),
      testChoice(label: 'Abaikan'),
    ],
  );
}

EventCard _investCard() {
  return testCard(
    'invest_ad',
    category: EventCategory.investmentScam,
    choices: [
      testChoice(label: 'Setor', investIn: testInvestmentSchemeId),
      testChoice(label: 'Abaikan'),
    ],
  );
}

StepApplied _chooseFirst(EventCard card, ContentBundle content, {GameState? state}) {
  final result = resolveChoice(
    state: (state ?? testState()).copyWith(pendingEventIds: [card.id]),
    card: card,
    choiceIndex: 0,
    content: content,
  );
  expect(result, isA<StepApplied>());
  return result as StepApplied;
}

PlayerStats _statsWithMoney(int moneyRupiah) {
  return PlayerStats(moneyRupiah: moneyRupiah, energy: 50, mood: 50, relationships: 50);
}

void main() {
  group('online gambling', () {
    test('a won bet adds the payout minus the stake', () {
      final settlement = settleBet(offer: _sureWin, betRngState: 1, dayNumber: 2);
      expect(settlement.netRupiah, testPayoutRupiah - testStakeRupiah);
      expect((settlement.logEntries.single as BetSettled).payoutRupiah, testPayoutRupiah);
    });

    test('a lost bet takes the whole stake', () {
      final settlement = settleBet(
        offer: _sureWin.copyWith(winChancePercent: 0),
        betRngState: 1,
        dayNumber: 2,
      );
      expect(settlement.netRupiah, -testStakeRupiah);
    });

    test('playing many times loses money', () {
      var betRngState = 5;
      var totalRupiah = 0;
      for (var play = 0; play < 2000; play++) {
        final settlement = settleBet(
          offer: testGamblingOffer(),
          betRngState: betRngState,
          dayNumber: 1,
        );
        betRngState = settlement.betRngState;
        totalRupiah += settlement.netRupiah;
      }
      expect(totalRupiah, isNegative);
    });

    test('a bet changes money, is logged and leaves card draws untouched', () {
      final card = _betCard();
      final state = testState();
      final result = _chooseFirst(card, testBundle(cards: [card]));
      final bet = result.logEntries.whereType<BetSettled>().single;
      final choice = result.logEntries.whereType<ChoiceMade>().single;
      expect(choice.moneyDeltaRupiah, bet.payoutRupiah - bet.stakeRupiah);
      expect(
        result.state.stats.moneyRupiah,
        state.stats.moneyRupiah + bet.payoutRupiah - bet.stakeRupiah,
      );
      expect(result.state.rngState, state.rngState);
      expect(result.state.betRngState, isNot(state.betRngState));
    });

    test('a bet without enough money is rejected', () {
      final card = _betCard();
      final result = resolveChoice(
        state: testState(stats: _statsWithMoney(testStakeRupiah - 1), pendingEventIds: [card.id]),
        card: card,
        choiceIndex: 0,
        content: testBundle(cards: [card]),
      );
      expect((result as StepRejected).reason, StepRejection.notEnoughMoney);
    });

    test('automatic play falls back to a choice it can pay for', () {
      final card = _betCard();
      final level = testLevel(daysPerRun: 2);
      final content = testBundle(cards: [card], level: level);
      final playthrough = playUntilEnd(
        state: testState(stats: _statsWithMoney(0), pendingEventIds: [card.id]),
        content: content,
        policy: firstChoicePolicy,
      );
      expect(playthrough.rejection, isNull);
      expect(playthrough.logEntries.whereType<ChoiceMade>().first.choiceIndex, 1);
    });

    test('addiction makes gambling cards more frequent, not other cards', () {
      final content = testBundle();
      final betCard = _betCard();
      final calmState = testState().copyWith(
        occurrencesByEventId: {betCard.id.value: 1, 'lunch': 1},
      );
      final addictedState = calmState.copyWith(
        stats: _statsWithMoney(0)
            .copyWith(gamblingAddiction: testAddictionPointsPerExtraWeight * 3),
      );
      expect(drawWeightOf(betCard, calmState, content), betCard.weight);
      expect(drawWeightOf(betCard, addictedState, content), betCard.weight + 3);
      expect(drawWeightOf(testCard('lunch'), addictedState, content), 1);
    });
  });

  group('investment scam', () {
    test('a deposit leaves the wallet and shows a growing balance', () {
      final card = _investCard();
      final result = _chooseFirst(card, testBundle(cards: [card]));
      final investment = result.state.investments.single;
      expect(result.state.stats.moneyRupiah, 1000000 - testDepositRupiah);
      expect(investment.shownBalanceRupiahOn(2), testDepositRupiah);
      expect(investment.shownBalanceRupiahOn(3), testDepositRupiah * 110 ~/ 100);
    });

    test('a second deposit joins the first one and keeps its collapse day', () {
      final card = _investCard();
      final content = testBundle(cards: [card]);
      final first = _chooseFirst(card, content);
      final second = _chooseFirst(card, content, state: first.state.copyWith(dayNumber: 3));
      final investment = second.state.investments.single;
      expect(investment.depositedRupiah, testDepositRupiah * 2);
      expect(investment.collapseDay, first.state.investments.single.collapseDay);
    });

    test('the whole deposit disappears on the collapse day without a payout', () {
      final card = _investCard();
      final level = testLevel(daysPerRun: 9, dayPlan: const DayPlan());
      final content = testBundle(cards: [card], level: level);
      final invested = _chooseFirst(card, content).state;
      final collapseDay = invested.investments.single.collapseDay;
      final morning = beginDay(
        state: invested.copyWith(dayNumber: collapseDay),
        content: content,
        level: level,
        rng: RunRng.fromSeed(1),
      );
      expect(morning.state.investments, isEmpty);
      expect(morning.state.stats.moneyRupiah, invested.stats.moneyRupiah);
      expect(
        morning.logEntries.whereType<InvestmentCollapsed>().single.lostRupiah,
        testDepositRupiah,
      );
    });
  });

  group('pay later installments', () {
    final product = testLoanProduct(interestRatePerMillionPerDay: 0)
        .copyWith(principalRupiah: 250001, upfrontFeeRupiah: 0, tenorDays: 4, installmentCount: 2);

    DebtLedger ledgerTakenOnDayOne() {
      return const DebtLedger()
          .takeLoan(
            product: product,
            dayNumber: 1,
            ratePerMillionPerDay: 0,
            lateFeeRatePerMillionPerDay: testLateFeeRatePerMillionPerDay,
          )
          .ledger;
    }

    test('are paid one at a time and add up to the principal', () {
      final first = ledgerTakenOnDayOne().settleDueDebts(
        dayNumber: 3,
        availableMoneyRupiah: 1000000,
      );
      final second = first.ledger.settleDueDebts(dayNumber: 5, availableMoneyRupiah: 1000000);
      expect(first.moneyChangeRupiah, -125000);
      expect(first.logEntries.whereType<DebtRepaid>().single.remainingInstallments, 1);
      expect(first.ledger.debts.single.dueDay, 5);
      expect(second.moneyChangeRupiah, -125001);
      expect(second.ledger.hasDebts, isFalse);
    });

    test('a late installment is counted again when the next one is missed', () {
      final firstMiss = ledgerTakenOnDayOne().settleDueDebts(dayNumber: 3, availableMoneyRupiah: 0);
      final catchUp = firstMiss.ledger.settleDueDebts(dayNumber: 5, availableMoneyRupiah: 125000);
      expect(firstMiss.newlyMissedDebts, hasLength(1));
      expect(catchUp.logEntries.whereType<DebtRepaid>(), hasLength(1));
      expect(catchUp.newlyMissedDebts, hasLength(1));
      expect(catchUp.ledger.debts.single.principalRupiah, 125001);
    });

    test('two overdue installments are both paid when there is enough money', () {
      final change = ledgerTakenOnDayOne().settleDueDebts(
        dayNumber: 6,
        availableMoneyRupiah: 250001,
      );
      expect(change.ledger.hasDebts, isFalse);
      expect(change.moneyChangeRupiah, -250001);
    });
  });

  test('missing a payment brings the lender event on the same night', () {
    final collectorCard = testCard(
      'collector',
      phase: DayPhase.night,
      category: EventCategory.debt,
      weight: 0,
      followUpOnly: true,
    );
    final product = testLoanProduct().copyWith(missedPaymentEventId: collectorCard.id);
    final level = testLevel(dayPlan: const DayPlan());
    final content = testBundle(cards: [collectorCard], level: level, loanProducts: [product]);
    final ledger = const DebtLedger()
        .takeLoan(
          product: product,
          dayNumber: 1,
          ratePerMillionPerDay: 0,
          lateFeeRatePerMillionPerDay: 0,
        )
        .ledger;
    final night = enterPhase(
      state: testState(
        dayNumber: 1 + testLoanTenorDays,
        stats: _statsWithMoney(0),
      ).copyWith(debtLedger: ledger),
      phase: DayPhase.night,
      content: content,
      level: level,
      rng: RunRng.fromSeed(1),
    );
    expect(night.state.pendingEventIds, [collectorCard.id]);
  });

  test('a choice stays free when it neither bets nor invests', () {
    final card = testCard('lunch');
    final result = _chooseFirst(
      card,
      testBundle(cards: [card]),
      state: testState(stats: _statsWithMoney(-5000)),
    );
    expect(result.state.stats.moneyRupiah, -5000);
  });
}
