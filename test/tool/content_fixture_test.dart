import 'package:sampai_gajian/core/content/content_bundle.dart';
import 'package:sampai_gajian/core/content/content_load_result.dart';
import 'package:sampai_gajian/core/content/content_loader.dart';
import 'package:sampai_gajian/core/content/content_validator.dart';
import 'package:sampai_gajian/core/engine/auto_play.dart';
import 'package:sampai_gajian/core/engine/run_log_entry.dart';
import 'package:sampai_gajian/core/engine/run_report_builder.dart';
import 'package:sampai_gajian/core/engine/run_start.dart';
import 'package:test/test.dart';

import '../../tool/src/content_check.dart';
import '../../tool/src/content_directory.dart';
import '../../tool/src/simulation_strategy.dart';

const _fixtureRootPath = 'test/fixtures/content';
const _seedsPerStrategy = 20;

ContentBundle _fixtureBundle() {
  final files = readContentDirectory(_fixtureRootPath);
  expect(files, isNotNull);
  final result = loadContentBundle(files ?? (throw StateError('fixture missing')));
  return switch (result) {
    ContentLoaded(:final bundle) => bundle,
    ContentLoadFailed(:final problems) => throw StateError(
      problems.map((problem) => problem.describe()).join('\n'),
    ),
  };
}

void main() {
  test('the fixture content passes validation without errors', () {
    final options = readValidationOptions(svgRootPath: 'assets/svg', isReleaseBuild: false);
    final errors = [
      for (final problem in validateContent(_fixtureBundle(), options))
        if (problem.isError) problem.describe(),
    ];
    expect(errors, isEmpty);
  });

  test('the fixture content is refused for a release build because it is fiction', () {
    final options = readValidationOptions(svgRootPath: 'assets/svg', isReleaseBuild: true);
    final errors = [
      for (final problem in validateContent(_fixtureBundle(), options))
        if (problem.isError) problem.message,
    ];
    expect(errors, isNotEmpty);
    expect(errors, everyElement(contains('angka fiksi')));
  });

  test('the game content passes validate_content', () {
    final check = checkContentDirectory(
      contentRootPath: defaultContentRootPath,
      svgRootPath: defaultSvgRootPath,
      isReleaseBuild: false,
    );
    final errors = [
      for (final problem in check.problems)
        if (problem.isError) problem.describe(),
    ];
    expect(errors, isEmpty);
  });

  test('the banned terms list skips common Indonesian words', () {
    final bannedTerms = readBannedTerms().map((term) => term.toLowerCase());
    expect(bannedTerms, isNot(contains('dana')));
    expect(bannedTerms, isNot(contains('mandiri')));
  });

  for (final strategy in SimulationStrategy.values) {
    test('every fixture run with ${strategy.cliName} reaches an ending', () {
      final content = _fixtureBundle();
      final levelId = content.levels.single.id;
      for (var seed = 1; seed <= _seedsPerStrategy; seed++) {
        final start = startRun(content: content, levelId: levelId, seed: seed) as RunStarted;
        final playthrough = playUntilEnd(
          state: start.state,
          content: content,
          policy: strategy.policy,
        );
        expect(playthrough.rejection, isNull);
        expect(playthrough.finalState.hasEnded, isTrue);
      }
    });
  }

  test('always_borrow takes loans and builds a report with interest', () {
    final content = _fixtureBundle();
    final levelId = content.levels.single.id;
    var borrowedRunCount = 0;
    for (var seed = 1; seed <= _seedsPerStrategy; seed++) {
      final start = startRun(content: content, levelId: levelId, seed: seed) as RunStarted;
      final playthrough = playUntilEnd(
        state: start.state,
        content: content,
        policy: SimulationStrategy.alwaysBorrow.policy,
      );
      if (playthrough.logEntries.whereType<LoanTaken>().isEmpty) {
        continue;
      }
      borrowedRunCount++;
      final report = reportForRun(
        content: content,
        levelId: levelId,
        seed: seed,
        choiceIndices: choiceIndicesFrom(playthrough.logEntries),
      );
      expect(report?.outcome.ending, playthrough.finalState.ending);
    }
    expect(borrowedRunCount, greaterThan(0));
  });
}
