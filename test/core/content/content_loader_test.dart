import 'package:sampai_gajian/core/content/content_files.dart';
import 'package:sampai_gajian/core/content/content_ids.dart';
import 'package:sampai_gajian/core/content/content_load_result.dart';
import 'package:sampai_gajian/core/content/content_loader.dart';
import 'package:sampai_gajian/core/content/content_problem.dart';
import 'package:sampai_gajian/core/content/day_phase.dart';
import 'package:sampai_gajian/core/content/event_category.dart';
import 'package:test/test.dart';

const _levelsJson = '''
{
  "levels": [
    {
      "id": "level_1",
      "number": 1,
      "character_name": "Tokoh Uji",
      "days_per_run": 7,
      "salary_rupiah": null,
      "salary_source_id": "pending_official_data",
      "starting_stats": {"money_rupiah": 0, "energy": 70, "mood": 60, "relationships": 60},
      "day_plan": {"events": {"min_random_cards": 1, "max_random_cards": 2}}
    }
  ]
}
''';

const _endingsJson = '''
{
  "rules": {"near_zero_money_max_rupiah": 100000, "debt_limit_rupiah": 2000000, "bad_debt_overdue_days": 3},
  "endings": [
    {"type": "secure", "stars": 3, "title": "Aman", "text": "Teks", "closing_line": "Penutup", "hint": "Petunjuk"}
  ]
}
''';

const _temptationsJson = '''
{
  "credit_score": {},
  "loan_products": [
    {
      "id": "fast_loan",
      "type": "illegal_online_loan",
      "lender_name": "Pinjam Kilat",
      "principal_rupiah": 1000000,
      "interest_rate_per_million_per_day": 10000,
      "late_fee_rate_per_million_per_day": 20000,
      "tenor_days": 3
    }
  ]
}
''';

const _sourcesJson = '{"sources": []}';

const _lunchEventsJson = '''
{
  "events": [
    {
      "id": "lunch",
      "levels": [1],
      "category": "food",
      "phase": "midday",
      "weight": 2,
      "title": "Makan siang",
      "text": "Waktunya makan siang.",
      "choices": [
        {"label": "Warteg", "effects": {"money": -25000, "energy": 10}},
        {"label": "Bawa bekal", "effects": {"money": -10000}}
      ]
    }
  ]
}
''';

ContentFiles _files({
  String levelsJson = _levelsJson,
  String endingsJson = _endingsJson,
  String temptationsJson = _temptationsJson,
  Map<String, String> eventJsonByPath = const {'events/common.json': _lunchEventsJson},
}) {
  return ContentFiles(
    levelsJson: levelsJson,
    endingsJson: endingsJson,
    temptationsJson: temptationsJson,
    sourcesJson: _sourcesJson,
    eventJsonByPath: eventJsonByPath,
  );
}

List<ContentProblem> _problemsOf(ContentLoadResult result) {
  return switch (result) {
    ContentLoaded() => const [],
    ContentLoadFailed(:final problems) => problems,
  };
}

void main() {
  test('valid files load into a bundle', () {
    final result = loadContentBundle(_files());
    expect(_problemsOf(result), isEmpty);
    final bundle = (result as ContentLoaded).bundle;
    final lunch = bundle.eventCardOrNull(const EventId('lunch'));
    expect(lunch?.phase, DayPhase.midday);
    expect(lunch?.category, EventCategory.food);
    expect(lunch?.choices.first.effects.moneyRupiah, -25000);
    expect(bundle.levels.single.salaryRupiah, isNull);
    expect(bundle.levels.single.salarySourceId, SourceId.pendingOfficialData);
    expect(bundle.creditScoreRules.worstScore, 5);
    expect(bundle.loanProductOrNull(const LoanProductId('fast_loan'))?.tenorDays, 3);
  });

  test('invalid JSON is reported with the file name', () {
    final problems = _problemsOf(loadContentBundle(_files(levelsJson: '{"levels": [')));
    expect(problems.single.location, ContentFiles.levelsPath);
    expect(problems.single.message, contains('JSON tidak valid'));
  });

  test('an unknown top-level key is an error', () {
    final problems = _problemsOf(
      loadContentBundle(_files(levelsJson: _levelsJson.replaceFirst('"levels"', '"levelz"'))),
    );
    expect(problems.map((problem) => problem.message), contains(contains('key tidak dikenal')));
  });

  test('an unknown key inside an item is an error', () {
    final events = _lunchEventsJson.replaceFirst('"weight": 2', '"weight": 2, "wieght": 3');
    final problems = _problemsOf(
      loadContentBundle(_files(eventJsonByPath: {'events/common.json': events})),
    );
    expect(problems.single.location, 'events/common.json events[0]');
    expect(problems.single.message, contains('wieght'));
  });

  test('a wrong value type is reported with its key', () {
    final events = _lunchEventsJson.replaceFirst('"weight": 2', '"weight": "two"');
    final problems = _problemsOf(
      loadContentBundle(_files(eventJsonByPath: {'events/common.json': events})),
    );
    expect(problems.single.message, startsWith('"weight"'));
  });

  test('the same event id in two files is an error', () {
    final problems = _problemsOf(
      loadContentBundle(
        _files(
          eventJsonByPath: {
            'events/common.json': _lunchEventsJson,
            'events/level_1.json': _lunchEventsJson,
          },
        ),
      ),
    );
    expect(problems.single.location, 'events/level_1.json');
    expect(problems.single.message, contains('lunch'));
  });

  test('missing ending rules are an error', () {
    final problems = _problemsOf(loadContentBundle(_files(endingsJson: '{"endings": []}')));
    expect(problems.single.message, contains('"rules" wajib ada'));
  });

  test('an unknown enum value is an error', () {
    final events = _lunchEventsJson.replaceFirst('"food"', '"snacks"');
    final problems = _problemsOf(
      loadContentBundle(_files(eventJsonByPath: {'events/common.json': events})),
    );
    expect(problems.single.message, startsWith('"category"'));
  });

  test('gambling offers and investment schemes are optional and load when present', () {
    final withoutTemptations = loadContentBundle(_files()) as ContentLoaded;
    expect(withoutTemptations.bundle.gamblingRules.offers, isEmpty);
    expect(withoutTemptations.bundle.investmentSchemes, isEmpty);

    const temptationsJson = '''
{
  "credit_score": {},
  "loan_products": [],
  "gambling": {
    "addiction_points_per_extra_weight": 10,
    "offers": [{"id": "bet", "stake_rupiah": 50000, "payout_rupiah": 80000, "win_chance_percent": 40}]
  },
  "investment_schemes": [
    {
      "id": "scheme",
      "name": "Untung Uji",
      "deposit_rupiah": 300000,
      "shown_profit_percent": 10,
      "profit_shown_after_days": 2,
      "collapse_after_days": 4
    }
  ]
}
''';
    final loaded = loadContentBundle(_files(temptationsJson: temptationsJson)) as ContentLoaded;
    expect(loaded.bundle.gamblingOfferOrNull(const GamblingOfferId('bet'))?.winChancePercent, 40);
    expect(
      loaded.bundle.investmentSchemeOrNull(const InvestmentSchemeId('scheme'))?.depositRupiah,
      300000,
    );
  });
}
