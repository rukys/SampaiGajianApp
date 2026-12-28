import 'package:flutter_test/flutter_test.dart';
import 'package:sampai_gajian/app/widgets/chunky_button.dart';
import 'package:sampai_gajian/app/widgets/effect_chip.dart';
import 'package:sampai_gajian/app/widgets/temptation_ad.dart';
import 'package:sampai_gajian/core/content/content_bundle.dart';
import 'package:sampai_gajian/core/content/content_ids.dart';
import 'package:sampai_gajian/core/content/day_phase.dart';
import 'package:sampai_gajian/core/content/event_card.dart';
import 'package:sampai_gajian/core/content/event_category.dart';
import 'package:sampai_gajian/core/content/temptation_type.dart';
import 'package:sampai_gajian/core/engine/investment.dart';
import 'package:sampai_gajian/core/engine/run_log_entry.dart';
import 'package:sampai_gajian/core/session/active_run.dart';
import 'package:sampai_gajian/features/day/effect_strip.dart';
import 'package:sampai_gajian/features/day/phone/wallet_app.dart';
import 'package:sampai_gajian/features/day/strong_moment.dart';
import 'package:sampai_gajian/features/event_card/event_card_view.dart';
import 'package:sampai_gajian/l10n/generated/app_localizations_id.dart';

import '../app/widgets/component_harness.dart';
import '../core/test_content.dart';

EventCard _loanCard() {
  return testCard(
    'loan_offer',
    category: EventCategory.temptation,
    choices: [
      testChoice(label: 'Ajukan', takeLoan: testLoanProductId),
      testChoice(label: 'Abaikan'),
    ],
  );
}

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

BetSettled _bet({required int payoutRupiah}) {
  return BetSettled(
    dayNumber: 2,
    offerId: testGamblingOfferId,
    stakeRupiah: testStakeRupiah,
    payoutRupiah: payoutRupiah,
  );
}

Future<void> _pumpCard(
  WidgetTester tester,
  EventCard card,
  ContentBundle content, {
  int moneyRupiah = 1000000,
}) {
  return pumpComponent(
    tester,
    EventCardView(
      card: card,
      phase: DayPhase.events,
      content: content,
      moneyRupiah: moneyRupiah,
      onChoose: (_) {},
    ),
  );
}

void main() {
  testWidgets('a legal loan is an ordinary card labelled Pinjaman', (tester) async {
    final card = _loanCard();
    final legalProduct = testLoanProduct().copyWith(type: TemptationType.legalOnlineLoan);
    await _pumpCard(tester, card, testBundle(cards: [card], loanProducts: [legalProduct]));
    expect(find.text('Pinjaman'), findsOneWidget);
    expect(find.byType(TemptationAd), findsNothing);
  });

  testWidgets('an illegal loan is shown as an ad', (tester) async {
    final card = _loanCard();
    await _pumpCard(tester, card, testBundle(cards: [card]));
    expect(find.byType(TemptationAd), findsOneWidget);
    expect(find.text('Pinjaman'), findsNothing);
  });

  testWidgets('a bet the player cannot pay for is locked and explained', (tester) async {
    final card = _betCard();
    await _pumpCard(tester, card, testBundle(cards: [card]), moneyRupiah: 0);
    final buttons = tester.widgetList<ChunkyButton>(find.byType(ChunkyButton)).toList();
    expect([for (final button in buttons) button.onPressed == null], [true, false]);
    expect(find.text('Uangmu tidak cukup untuk pilihan yang terkunci.'), findsOneWidget);
  });

  test('bet results are plain text and a win is never shown as positive', () {
    final strings = AppLocalizationsId();
    final content = testBundle();
    final lost = effectLabelsFor([_bet(payoutRupiah: 0)], content, strings).single;
    final won = effectLabelsFor([_bet(payoutRupiah: testPayoutRupiah)], content, strings).single;
    expect(lost, (text: 'Kalah, Rp50.000 hilang', tone: EffectTone.negative));
    expect(won, (text: 'Menang, uangmu bertambah Rp30.000', tone: EffectTone.neutral));
  });

  test('a bet never counts as a strong moment', () {
    final run = ActiveRun(
      seed: 1,
      state: testState(),
      logEntries: const [],
      lastStepEntries: [_bet(payoutRupiah: testPayoutRupiah)],
    );
    expect(isStrongMoment(run, testBundle()), isFalse);
  });

  testWidgets('the wallet shows the balance the scheme claims and the real deposit', (
    tester,
  ) async {
    final run = ActiveRun(
      seed: 1,
      state: testState(dayNumber: 3).copyWith(
        investments: const [
          Investment(
            schemeId: InvestmentSchemeId('scheme_test'),
            schemeName: 'Untung Uji',
            depositedRupiah: 300000,
            shownProfitPercent: 10,
            profitShownDay: 3,
            collapseDay: 5,
          ),
        ],
      ),
      logEntries: const [],
    );
    await pumpComponent(tester, WalletApp(run: run, content: testBundle()));
    expect(find.text('Rp330.000'), findsOneWidget);
    expect(find.textContaining('Uang yang kamu setor Rp300.000.'), findsOneWidget);
  });
}
