import 'package:sampai_gajian/core/content/ending_type.dart';
import 'package:test/test.dart';

import '../../tool/src/content_check.dart';
import '../../tool/src/simulated_run.dart';
import '../../tool/src/simulation_strategy.dart';
import '../../tool/src/simulation_summary.dart';
import 'directory_bundle.dart';

const _firstSeed = 1;
const _runCount = 200;
const _minCasualFinishedPercent = 95;
const _minBalancedSecurePercent = 85;
const _maxGamblerSecurePercent = 30;
const _minBorrowerInDebtPercent = 60;

void testLevelBalance({
  required int levelNumber,
  required int minCasualSecurePercent,
  required int maxCasualSecurePercent,
}) {
  final content = bundleFromDirectory(defaultContentRootPath);
  final level = content.levels.singleWhere((level) => level.number == levelNumber);

  SimulationSummary summaryOf(SimulationStrategy strategy) {
    return SimulationSummary(
      simulateRuns(
        content: content,
        levelId: level.id,
        policy: strategy.policy,
        freeActionPolicy: strategy.freeActionPolicy(content),
        firstSeed: _firstSeed,
        runCount: _runCount,
      ),
    );
  }

  test('an ordinary player reaches payday on level $levelNumber with the intended difficulty', () {
    final summary = summaryOf(SimulationStrategy.casual);
    expect(summary.finishedMonthPercent, greaterThanOrEqualTo(_minCasualFinishedPercent));
    expect(
      summary.endingPercent(EndingType.secure),
      inInclusiveRange(minCasualSecurePercent, maxCasualSecurePercent),
    );
  });

  test('careful play usually ends level $levelNumber safely', () {
    final summary = summaryOf(SimulationStrategy.balanced);
    expect(
      summary.endingPercent(EndingType.secure),
      greaterThanOrEqualTo(_minBalancedSecurePercent),
    );
  });

  test('gambling every time rarely ends level $levelNumber safely', () {
    final summary = summaryOf(SimulationStrategy.alwaysGamble);
    expect(
      summary.endingPercentWhenTempted(EndingType.secure),
      lessThanOrEqualTo(_maxGamblerSecurePercent),
    );
  });

  test('borrowing every time mostly ends level $levelNumber in debt', () {
    final summary = summaryOf(SimulationStrategy.alwaysBorrow);
    expect(
      summary.endingPercent(EndingType.inDebt),
      greaterThanOrEqualTo(_minBorrowerInDebtPercent),
    );
  });
}
