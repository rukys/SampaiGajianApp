import 'package:sampai_gajian/core/content/card_slot.dart';
import 'package:sampai_gajian/core/content/choice.dart';
import 'package:sampai_gajian/core/content/content_bundle.dart';
import 'package:sampai_gajian/core/content/content_ids.dart';
import 'package:sampai_gajian/core/content/content_problem.dart';
import 'package:sampai_gajian/core/content/content_validation_options.dart';
import 'package:sampai_gajian/core/content/content_validator.dart';
import 'package:sampai_gajian/core/content/daily_action.dart';
import 'package:sampai_gajian/core/content/day_plan.dart';
import 'package:sampai_gajian/core/content/event_category.dart';
import 'package:sampai_gajian/core/content/event_conditions.dart';
import 'package:sampai_gajian/core/content/follow_up.dart';
import 'package:sampai_gajian/core/content/personal_goal.dart';
import 'package:sampai_gajian/core/content/phase_plan.dart';
import 'package:sampai_gajian/core/content/scheduled_event.dart';
import 'package:sampai_gajian/core/content/stat_effects.dart';
import 'package:sampai_gajian/core/content/temptation_type.dart';
import 'package:test/test.dart';

import '../test_content.dart';

const _options = ContentValidationOptions(
  maxAbsoluteStatEffect: 40,
  maxAbsoluteMoneyEffectRupiah: 5000000,
  bannedTerms: ['BankNyata'],
);

List<String> _errorsFor(ContentBundle bundle, {ContentValidationOptions options = _options}) {
  return [
    for (final problem in validateContent(bundle, options))
      if (problem.isError) problem.describe(),
  ];
}

ContentBundle _bundleWithCards(List<Choice> choices, {String text = 'Kejadian biasa.'}) {
  return testBundle(
    cards: [testCard('lunch', choices: choices).copyWith(text: text)],
  );
}

void main() {
  test('the shared test bundle has no errors', () {
    expect(_errorsFor(testBundle(cards: [testCard('lunch')])), isEmpty);
  });

  test('a card needs a title that fits on one line', () {
    List<String> errorsForTitle(String title) {
      return _errorsFor(testBundle(cards: [testCard('lunch').copyWith(title: title)]));
    }

    expect(errorsForTitle(' '), [contains('title: teks kosong')]);
    expect(errorsForTitle('Judul yang terlalu panjang untuk satu baris'), [
      contains('title paling panjang'),
    ]);
  });

  test('a card needs two or three choices', () {
    expect(_errorsFor(_bundleWithCards([testChoice()])), [contains('jumlah pilihan')]);
  });

  test('a follow-up must point to an existing card', () {
    final errors = _errorsFor(
      _bundleWithCards([
        const Choice(
          label: 'Pinjam',
          followUp: FollowUp(eventId: EventId('ghost'), afterDays: 1),
        ),
        testChoice(),
      ]),
    );
    expect(errors, [contains('"ghost" tidak ada')]);
  });

  test('a loan must point to an existing product', () {
    final errors = _errorsFor(
      _bundleWithCards([testChoice(takeLoan: const LoanProductId('ghost_loan')), testChoice()]),
    );
    expect(errors, [contains('take_loan "ghost_loan"')]);
  });

  test('effects over the limit are errors', () {
    final errors = _errorsFor(
      _bundleWithCards([
        testChoice(effects: const StatEffects(mood: 41, moneyRupiah: -5000001)),
        testChoice(),
      ]),
    );
    expect(errors, hasLength(2));
  });

  test('player text must not use em dash, emoji or banned brand names', () {
    expect(_errorsFor(_bundleWithCards([testChoice(), testChoice()], text: 'Gajian \u2014 aman')), [
      contains('em dash'),
    ]);
    expect(_errorsFor(_bundleWithCards([testChoice(), testChoice()], text: 'Asik \u{1F600}')), [
      contains('emoji'),
    ]);
    expect(
      _errorsFor(_bundleWithCards([testChoice(), testChoice()], text: 'Transfer ke banknyata.')),
      [contains('BankNyata')],
    );
    expect(
      _errorsFor(_bundleWithCards([testChoice(), testChoice()], text: 'Transfer ke BankNyataku.')),
      isEmpty,
    );
  });

  test('a slot needs a card of its category', () {
    final bundle = testBundle(
      level: testLevel(
        dayPlan: const DayPlan(
          events: PhasePlan(slots: [CardSlot(category: EventCategory.transport)]),
        ),
      ),
      cards: [testCard('lunch')],
    );
    expect(_errorsFor(bundle), [contains('slot transport')]);
  });

  test('random draws need enough cards for the whole run', () {
    final bundle = testBundle(
      level: testLevel(
        daysPerRun: 3,
        dayPlan: const DayPlan(events: PhasePlan(minRandomCards: 2, maxRandomCards: 2)),
      ),
      cards: [testCard('lunch')],
    );
    expect(_errorsFor(bundle), [contains('butuh 6')]);
  });

  test('every ending type must exist once', () {
    final bundle = ContentBundle(
      levels: [testLevel()],
      eventCards: [testCard('lunch')],
      endingRules: testBundle().endingRules,
      endings: testEndings().skip(1).toList(),
      creditScoreRules: testBundle().creditScoreRules,
      loanProducts: [testLoanProduct()],
      sources: testBundle().sources,
    );
    expect(_errorsFor(bundle), [contains('ending secure')]);
  });

  group('official data', () {
    ContentBundle pendingSalaryBundle({int? salaryRupiah}) {
      final level = testLevel(salaryRupiah: salaryRupiah)
          .copyWith(salarySourceId: SourceId.pendingOfficialData);
      return testBundle(level: level, cards: [testCard('lunch')]);
    }

    test('pending data is a warning while developing', () {
      final problems = validateContent(pendingSalaryBundle(), _options);
      expect(problems.single.severity, ContentProblemSeverity.warning);
    });

    test('pending data is an error for a release build', () {
      const releaseOptions = ContentValidationOptions(
        maxAbsoluteStatEffect: 40,
        maxAbsoluteMoneyEffectRupiah: 5000000,
        isReleaseBuild: true,
      );
      expect(_errorsFor(pendingSalaryBundle(), options: releaseOptions), [
        contains('menunggu data resmi'),
      ]);
    });

    test('a value next to a pending source is an error', () {
      expect(_errorsFor(pendingSalaryBundle(salaryRupiah: 1)), [contains('harus null')]);
    });

    test('a real number needs a source', () {
      final level = testLevel().copyWith(salarySourceId: null);
      expect(_errorsFor(testBundle(level: level, cards: [testCard('lunch')])), [
        contains('wajib punya source_id'),
      ]);
    });

    test('fiction numbers are a warning while developing and an error for release', () {
      final base = testBundle(cards: [testCard('lunch')]);
      final fictionBundle = ContentBundle(
        levels: base.levels,
        eventCards: base.eventCards,
        endingRules: base.endingRules,
        endings: base.endings,
        creditScoreRules: base.creditScoreRules,
        loanProducts: base.loanProducts,
        sources: [for (final source in base.sources) source.copyWith(isFiction: true)],
      );
      const releaseOptions = ContentValidationOptions(
        maxAbsoluteStatEffect: 40,
        maxAbsoluteMoneyEffectRupiah: 5000000,
        isReleaseBuild: true,
      );
      expect(_errorsFor(fictionBundle), isEmpty);
      expect(validateContent(fictionBundle, _options), isNotEmpty);
      expect(_errorsFor(fictionBundle, options: releaseOptions), [
        contains('angka fiksi'),
        contains('angka fiksi'),
      ]);
    });

    test('a source must exist in sources.json', () {
      final level = testLevel().copyWith(salarySourceId: const SourceId('unknown_source'));
      expect(_errorsFor(testBundle(level: level, cards: [testCard('lunch')])), [
        contains('"unknown_source"'),
      ]);
    });
  });

  group('temptations', () {
    List<String> errorsForChoice(Choice choice, {EventCategory category = EventCategory.gambling}) {
      return _errorsFor(
        testBundle(
          cards: [
            testCard('ad', category: category, choices: [choice, testChoice()]),
          ],
        ),
      );
    }

    test('a gambling offer must lose money on average', () {
      final fairOffer = testGamblingOffer().copyWith(stakeRupiah: 50000, payoutRupiah: 100000);
      expect(
        _errorsFor(
          testBundle(
            cards: [testCard('lunch')],
            gamblingOffer: fairOffer.copyWith(winChancePercent: 50),
          ),
        ),
        [contains('nilai harapan')],
      );
    });

    test('a bet must raise addiction and count as gambling', () {
      final bet = testChoice(placeBet: testGamblingOfferId);
      final addictiveBet = bet.copyWith(effects: const StatEffects(gamblingAddiction: 5));
      expect(errorsForChoice(bet), [contains('gambling_addiction')]);
      expect(errorsForChoice(addictiveBet), isEmpty);
      expect(errorsForChoice(addictiveBet, category: EventCategory.food), [
        contains('berkategori gambling'),
      ]);
    });

    test('unknown bets and schemes are errors', () {
      const bet = Choice(
        label: 'Pasang',
        placeBet: GamblingOfferId('ghost'),
        effects: StatEffects(gamblingAddiction: 5),
      );
      const deposit = Choice(label: 'Setor', investIn: InvestmentSchemeId('ghost'));
      expect(errorsForChoice(bet), [contains('place_bet "ghost"')]);
      expect(errorsForChoice(deposit, category: EventCategory.investmentScam), [
        contains('invest_in "ghost"'),
      ]);
    });

    test('a card always keeps a choice that costs nothing', () {
      final bet = testChoice(
        placeBet: testGamblingOfferId,
        effects: const StatEffects(gamblingAddiction: 5),
      );
      final bundle = testBundle(
        cards: [
          testCard('ad', category: EventCategory.gambling, choices: [bet, bet]),
        ],
      );
      expect(_errorsFor(bundle), [contains('harus ada pilihan tanpa place_bet')]);
    });

    test('a scheme must collapse before the level ends', () {
      ContentBundle bundleWithLastDay(int maxDay) {
        return testBundle(
          level: testLevel(daysPerRun: 7),
          cards: [
            testCard('lunch').copyWith(conditions: const EventConditions()),
            testCard(
              'invite',
              category: EventCategory.investmentScam,
              conditions: EventConditions(maxDay: maxDay),
              choices: [
                testChoice(investIn: testInvestmentSchemeId),
                testChoice(),
              ],
            ),
          ],
        );
      }

      expect(_errorsFor(bundleWithLastDay(4)), isEmpty);
      expect(_errorsFor(bundleWithLastDay(5)), [contains('dana belum hilang')]);
    });

    test('an illegal loan must cost more than a legal one', () {
      final legal = testLoanProduct().copyWith(
        id: const LoanProductId('legal_test'),
        type: TemptationType.legalOnlineLoan,
        interestRateSourceId: testFictionSourceId,
        lateFeeRateSourceId: testFictionSourceId,
      );
      final bundle = testBundle(
        cards: [testCard('lunch')],
        loanProducts: [testLoanProduct(), legal],
      );
      expect(_errorsFor(bundle), [contains('pinjol ilegal harus lebih tinggi')]);
    });

    test('a legal loan rate needs a source', () {
      final legal = testLoanProduct().copyWith(type: TemptationType.legalOnlineLoan);
      final errors = _errorsFor(testBundle(cards: [testCard('lunch')], loanProducts: [legal]));
      expect(errors, hasLength(2));
      expect(errors, everyElement(contains('wajib punya source_id')));
    });

    test('installments must divide the tenor and the missed payment card must exist', () {
      final product = testLoanProduct().copyWith(
        tenorDays: 5,
        installmentCount: 2,
        missedPaymentEventId: const EventId('ghost'),
      );
      expect(_errorsFor(testBundle(cards: [testCard('lunch')], loanProducts: [product])), [
        contains('habis dibagi'),
        contains('missed_payment_event_id "ghost"'),
      ]);
    });
  });

  group('plans', () {
    const goal = PersonalGoal(
      level: testLevelNumber,
      category: EventCategory.shopping,
      title: 'Sepatu',
      reason: 'Sepatu lama bolong.',
      reachedText: 'Sepatunya terbeli.',
      missedText: 'Belum terbeli.',
      priceRupiah: 100000,
    );
    const saving = DailyAction(
      id: DailyActionId('save'),
      levels: [testLevelNumber],
      category: EventCategory.other,
      label: 'Isi celengan',
      description: 'Sisihkan uang.',
      saveToGoalRupiah: 50000,
    );

    ContentBundle bundleWith({
      List<DailyAction> actions = const [saving],
      List<PersonalGoal> goals = const [goal],
      List<ScheduledEvent> scheduledEvents = const [],
    }) {
      final base = testBundle(
        cards: [testCard('lunch')],
        level: testLevel().copyWith(scheduledEvents: scheduledEvents),
      );
      return ContentBundle(
        levels: base.levels,
        eventCards: base.eventCards,
        endingRules: base.endingRules,
        endings: base.endings,
        creditScoreRules: base.creditScoreRules,
        loanProducts: base.loanProducts,
        gamblingRules: base.gamblingRules,
        investmentSchemes: base.investmentSchemes,
        sources: base.sources,
        dailyActions: actions,
        personalGoals: goals,
      );
    }

    test('a complete plan has no errors', () {
      expect(_errorsFor(bundleWith()), isEmpty);
    });

    test('saving needs a goal and a goal needs a price', () {
      expect(_errorsFor(bundleWith(goals: const [])), [contains('belum punya personal_goals')]);
      expect(_errorsFor(bundleWith(goals: [goal.copyWith(priceRupiah: 0)])), [
        contains('price_rupiah'),
      ]);
    });

    test('cooking ahead must name a routine of the level', () {
      final cooking = saving.copyWith(saveToGoalRupiah: null, coversRoutineTomorrow: 'ghost');
      expect(_errorsFor(bundleWith(actions: [cooking])), [contains('"ghost" tidak ada')]);
    });

    test('a scheduled event needs an existing card and days inside the month', () {
      const unknown = ScheduledEvent(eventId: EventId('ghost'), minDay: 1, maxDay: 2);
      const late = ScheduledEvent(eventId: EventId('lunch'), minDay: 2, maxDay: 40);
      expect(_errorsFor(bundleWith(scheduledEvents: const [unknown])), [
        contains('kartu tidak ada'),
      ]);
      expect(_errorsFor(bundleWith(scheduledEvents: const [late])), [contains('min_day')]);
    });
  });
}
