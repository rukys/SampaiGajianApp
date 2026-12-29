import 'package:sampai_gajian/core/content/content_bundle.dart';
import 'package:sampai_gajian/core/content/content_ids.dart';
import 'package:sampai_gajian/core/content/ending_type.dart';
import 'package:sampai_gajian/core/content/event_category.dart';
import 'package:sampai_gajian/core/content/event_conditions.dart';
import 'package:sampai_gajian/core/content/stat_effects.dart';
import 'package:sampai_gajian/core/engine/auto_play.dart';
import 'package:sampai_gajian/core/engine/run_log_entry.dart';
import 'package:sampai_gajian/core/engine/run_report.dart';
import 'package:sampai_gajian/core/engine/run_report_builder.dart';
import 'package:sampai_gajian/core/engine/run_start.dart';
import 'package:test/test.dart';

import '../test_content.dart';

const _betLossRupiah = 300000;

ContentBundle _betBundle() {
  return testBundle(
    cards: [
      testCard(
        'bet',
        category: EventCategory.gambling,
        choices: [
          testChoice(
            label: 'Pasang',
            effects: const StatEffects(moneyRupiah: -_betLossRupiah, gamblingAddiction: 10),
          ),
          testChoice(label: 'Abaikan'),
        ],
      ),
    ],
  );
}

ContentBundle _loanBundle() {
  return testBundle(
    cards: [
      testCard(
        'loan_offer',
        category: EventCategory.temptation,
        choices: [
          testChoice(takeLoan: testLoanProductId),
          testChoice(),
        ],
      ),
    ],
  );
}

RunReport _reportFor(ContentBundle content, List<int> choiceIndices) {
  final report = reportForRun(
    content: content,
    levelId: testLevelId,
    seed: 1,
    choiceIndices: choiceIndices,
  );
  expect(report, isNotNull);
  return report ?? (throw StateError('report missing'));
}

void main() {
  test('choice indices are read back from the run log', () {
    final content = _betBundle();
    final start = startRun(content: content, levelId: testLevelId, seed: 1) as RunStarted;
    final playthrough = playUntilEnd(
      state: start.state,
      content: content,
      policy: (state, card) => state.dayNumber == 2 ? 1 : 0,
    );
    expect(choiceIndicesFrom(playthrough.logEntries), [0, 1, 0]);
  });

  test('the report totals spending and gambling losses', () {
    final report = _reportFor(_betBundle(), const [0, 0, 0]);
    expect(report.outcome.ending, EndingType.secure);
    expect(report.outcome.stars, testEndingStars[EndingType.secure]);
    expect(report.outcome.finalMoneyRupiah, 2000000 - 3 * _betLossRupiah);
    expect(report.spendingRupiahByCategory[EventCategory.housing], testRentRupiah);
    expect(report.spendingRupiahByCategory[EventCategory.gambling], 3 * _betLossRupiah);
    expect(report.gamblingLossRupiah, 3 * _betLossRupiah);
    expect(report.investmentScamLossRupiah, 0);
    expect(report.closingLine, 'Penutup secure');
  });

  test('key decisions compare the choice made with the best alternative', () {
    final report = _reportFor(_betBundle(), const [0, 1, 0]);
    expect(report.keyDecisions, hasLength(keyDecisionCount));
    expect(report.keyDecisions.map((decision) => decision.dayNumber), [1, 2, 3]);
    final first = report.keyDecisions.first;
    expect(first.eventId, const EventId('bet'));
    expect(first.chosenIndex, 0);
    expect(first.alternativeIndex, 1);
    expect(
      first.alternativeOutcome.netWorthRupiah - first.actualOutcome.netWorthRupiah,
      _betLossRupiah,
    );
    expect(first.impactScore, _betLossRupiah);
  });

  test('key decisions also show a loss that was avoided', () {
    final report = _reportFor(_betBundle(), const [1, 1, 1]);
    final first = report.keyDecisions.first;
    expect(
      first.actualOutcome.netWorthRupiah - first.alternativeOutcome.netWorthRupiah,
      _betLossRupiah,
    );
  });

  test('a choice with no different outcome is not a key decision', () {
    final content = testBundle(cards: [testCard('weather')]);
    final report = _reportFor(content, const [0, 0, 0]);
    expect(report.keyDecisions, isEmpty);
  });

  test('the report totals interest and repaid debt', () {
    final report = _reportFor(_loanBundle(), const [0, 0, 0]);
    expect(report.totalInterestRupiah, 12000);
    expect(report.totalLateFeeRupiah, 0);
    expect(report.spendingRupiahByCategory[EventCategory.debt], testLoanPrincipalRupiah + 8000);
    expect(report.outcome.ending, EndingType.inDebt);
    expect(report.outcome.outstandingDebtRupiah, 2 * testLoanPrincipalRupiah + 4000);
  });

  test('an alternative does not blame the player for offers they never saw', () {
    final content = testBundle(
      cards: [
        testCard(
          'group_invite',
          conditions: const EventConditions(excludesFlags: ['joined']),
          choices: [
            testChoice(
              label: 'Gabung',
              effects: const StatEffects(moneyRupiah: -_betLossRupiah),
              setFlags: const ['joined'],
            ),
            testChoice(label: 'Abaikan'),
          ],
        ),
        testCard(
          'loan_offer',
          category: EventCategory.temptation,
          conditions: const EventConditions(requiresFlags: ['joined']),
          choices: [
            testChoice(label: 'Pinjam', takeLoan: testLoanProductId),
            testChoice(label: 'Tolak'),
          ],
        ),
      ],
    );
    final report = _reportFor(content, const [1, 1, 1]);
    expect(report.keyDecisions, isNotEmpty);
    for (final decision in report.keyDecisions) {
      expect(decision.alternativeOutcome.outstandingDebtRupiah, 0);
      expect(decision.impactScore, _betLossRupiah);
    }
  });

  test('a card drawn on another day gets the answer the player gave before', () {
    final content = _loanBundle();
    final start = startRun(content: content, levelId: testLevelId, seed: 1) as RunStarted;
    final playthrough = playUntilEnd(
      state: start.state,
      content: content,
      policy: (state, card) => state.dayNumber == 1 ? 0 : 1,
    );
    final policy = alternativeReplayPolicy(playthrough.logEntries.whereType<ChoiceMade>().toList());
    final card = content.eventCards.first;
    expect(policy(testState(dayNumber: 1), card), 0);
    expect(policy(testState(dayNumber: 2), card), 1);
    expect(policy(testState(dayNumber: 9), card), 1);
  });

  test('a level that cannot start gives no report', () {
    final report = reportForRun(
      content: testBundle(level: testLevel(salaryRupiah: null)),
      levelId: testLevelId,
      seed: 1,
      choiceIndices: const [],
    );
    expect(report, isNull);
  });
}
