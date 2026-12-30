import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sampai_gajian/app/theme/game_motion.dart';
import 'package:sampai_gajian/app/widgets/rolling_rupiah.dart';
import 'package:sampai_gajian/core/content/day_phase.dart';
import 'package:sampai_gajian/core/content/event_card.dart';
import 'package:sampai_gajian/core/content/event_category.dart';
import 'package:sampai_gajian/core/content/temptation_type.dart';
import 'package:sampai_gajian/core/engine/run_log_entry.dart';
import 'package:sampai_gajian/features/day/coin_motion.dart';
import 'package:sampai_gajian/features/day/money_counter.dart';

import '../app/widgets/component_harness.dart';
import '../core/test_content.dart';

RunLogEntry _choiceOn(EventCard card, {required int moneyDeltaRupiah}) {
  return RunLogEntry.choiceMade(
    dayNumber: 1,
    phase: DayPhase.events,
    eventId: card.id,
    choiceIndex: 0,
    spendingCategory: card.category,
    moneyDeltaRupiah: moneyDeltaRupiah,
    energyDelta: 0,
    moodDelta: 0,
    relationshipsDelta: 0,
    gamblingAddictionDelta: 0,
  );
}

void main() {
  group('hasCoinMotion', () {
    bool coinsFor(EventCategory category, {int moneyDeltaRupiah = -20000}) {
      final card = testCard('spending', category: category);
      return hasCoinMotion([
        _choiceOn(card, moneyDeltaRupiah: moneyDeltaRupiah),
      ], testBundle(cards: [card]));
    }

    test('is on for ordinary spending and income', () {
      expect(coinsFor(EventCategory.food), isTrue);
      expect(coinsFor(EventCategory.work, moneyDeltaRupiah: 80000), isTrue);
    });

    test('is off when no money moved', () {
      expect(coinsFor(EventCategory.food, moneyDeltaRupiah: 0), isFalse);
    });

    test('is off for every temptation', () {
      expect(coinsFor(EventCategory.gambling), isFalse);
      expect(coinsFor(EventCategory.investmentScam, moneyDeltaRupiah: 90000), isFalse);
      expect(coinsFor(EventCategory.temptation, moneyDeltaRupiah: 90000), isFalse);
    });

    test('is off when a loan pays out', () {
      final card = testCard('loan', category: EventCategory.debt);
      final entries = [
        _choiceOn(card, moneyDeltaRupiah: 900000),
        const RunLogEntry.loanTaken(
          dayNumber: 1,
          debtNumber: 1,
          loanProductId: testLoanProductId,
          temptationType: TemptationType.illegalOnlineLoan,
          principalRupiah: testLoanPrincipalRupiah,
          receivedRupiah: 900000,
        ),
      ];
      expect(hasCoinMotion(entries, testBundle(cards: [card])), isFalse);
    });
  });

  test('larger amounts throw more coins up to a limit', () {
    expect(flyingCoinCountFor(0), 0);
    expect(flyingCoinCountFor(-3000), 1);
    expect(flyingCoinCountFor(30000), 3);
    expect(flyingCoinCountFor(-900000), maxFlyingCoins);
  });

  group('RollingRupiah', () {
    Widget amount(int amountRupiah) {
      return RollingRupiah(amountRupiah: amountRupiah, builder: (context, amount) => Text(amount));
    }

    testWidgets('counts to the new amount', (tester) async {
      await pumpComponent(tester, amount(100000));
      expect(find.text('Rp100.000'), findsOneWidget);

      await pumpComponent(tester, amount(40000));
      expect(find.text('Rp40.000'), findsOneWidget);
    });

    testWidgets('shows amounts in between while counting', (tester) async {
      final amountRupiah = ValueNotifier(100000);
      addTearDown(amountRupiah.dispose);
      await pumpComponent(
        tester,
        ValueListenableBuilder(
          valueListenable: amountRupiah,
          builder: (context, value, child) => amount(value),
        ),
      );

      amountRupiah.value = 0;
      await tester.pump();
      await tester.pump(GameMotion.moneyCount ~/ 4);

      expect(find.text('Rp100.000'), findsNothing);
      expect(find.text('Rp0'), findsNothing);
      await tester.pumpAndSettle();
      expect(find.text('Rp0'), findsOneWidget);
    });
  });
}
