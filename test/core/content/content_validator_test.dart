import 'package:sampai_gajian/core/content/card_slot.dart';
import 'package:sampai_gajian/core/content/choice.dart';
import 'package:sampai_gajian/core/content/content_bundle.dart';
import 'package:sampai_gajian/core/content/content_ids.dart';
import 'package:sampai_gajian/core/content/content_problem.dart';
import 'package:sampai_gajian/core/content/content_validation_options.dart';
import 'package:sampai_gajian/core/content/content_validator.dart';
import 'package:sampai_gajian/core/content/day_plan.dart';
import 'package:sampai_gajian/core/content/event_category.dart';
import 'package:sampai_gajian/core/content/follow_up.dart';
import 'package:sampai_gajian/core/content/phase_plan.dart';
import 'package:sampai_gajian/core/content/stat_effects.dart';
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
}
