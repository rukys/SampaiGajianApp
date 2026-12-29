import 'package:sampai_gajian/core/content/content_bundle.dart';
import 'package:sampai_gajian/core/content/content_ids.dart';
import 'package:sampai_gajian/core/content/temptation_type.dart';
import 'package:sampai_gajian/core/engine/auto_play.dart';
import 'package:sampai_gajian/core/engine/run_log_entry.dart';
import 'package:sampai_gajian/core/engine/run_report_builder.dart';
import 'package:sampai_gajian/core/engine/run_start.dart';
import 'package:test/test.dart';

import '../../tool/src/content_check.dart';
import '../../tool/src/simulation_strategy.dart';
import 'directory_bundle.dart';

const _percentScale = 100;
const _seedCount = 60;
const _collapseEventIds = [EventId('scheme_collapse'), EventId('scheme_collapse_with_friend')];

List<(int, Playthrough)> _playSeeds(ContentBundle content, SimulationStrategy strategy) {
  final levelId = content.levels.first.id;
  return [
    for (var seed = 1; seed <= _seedCount; seed++)
      (
        seed,
        playUntilEnd(
          state: (startRun(content: content, levelId: levelId, seed: seed) as RunStarted).state,
          content: content,
          policy: strategy.policy,
        ),
      ),
  ];
}

void main() {
  final content = bundleFromDirectory(defaultContentRootPath);

  test('the game has every loan type', () {
    final types = {for (final product in content.loanProducts) product.type};
    expect(
      types,
      containsAll([
        TemptationType.legalOnlineLoan,
        TemptationType.illegalOnlineLoan,
        TemptationType.payLater,
      ]),
    );
  });

  test('every bet loses money on average', () {
    for (final offer in content.gamblingRules.offers) {
      expect(
        offer.payoutRupiah * offer.winChancePercent,
        lessThan(offer.stakeRupiah * _percentScale),
        reason: offer.id.value,
      );
    }
  });

  test('every lender reacts to a missed payment', () {
    expect([
      for (final product in content.loanProducts) product.missedPaymentEventId,
    ], everyElement(isNotNull));
  });

  test('invested money always disappears on the day the collapse card appears', () {
    var investedRunCount = 0;
    for (final (_, playthrough) in _playSeeds(content, SimulationStrategy.alwaysInvest)) {
      final collapses = playthrough.logEntries.whereType<InvestmentCollapsed>();
      final collapseCards = playthrough.logEntries.whereType<CardDrawn>().where(
        (entry) => _collapseEventIds.any((eventId) => eventId == entry.eventId),
      );
      expect(playthrough.finalState.investments, isEmpty);
      expect(
        [for (final entry in collapseCards) entry.dayNumber],
        [for (final entry in collapses) entry.dayNumber],
      );
      investedRunCount += collapses.length;
    }
    expect(investedRunCount, greaterThan(0));
  });

  test('the report repeats the same bets as the run', () {
    var gamblingRunCount = 0;
    for (final (seed, playthrough) in _playSeeds(
      content,
      SimulationStrategy.alwaysGamble,
    ).take(10)) {
      if (playthrough.logEntries.whereType<BetSettled>().isEmpty) {
        continue;
      }
      gamblingRunCount++;
      final report = reportForRun(
        content: content,
        levelId: content.levels.first.id,
        seed: seed,
        choiceIndices: choiceIndicesFrom(playthrough.logEntries),
      );
      expect(report?.outcome.finalMoneyRupiah, playthrough.finalState.stats.moneyRupiah);
    }
    expect(gamblingRunCount, greaterThan(0));
  });
}
