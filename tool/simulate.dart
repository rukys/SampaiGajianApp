import 'dart:io';

import 'package:args/args.dart';
import 'package:sampai_gajian/core/content/content_bundle.dart';
import 'package:sampai_gajian/core/content/content_load_result.dart';
import 'package:sampai_gajian/core/content/content_loader.dart';
import 'package:sampai_gajian/core/engine/auto_play.dart';
import 'package:sampai_gajian/core/engine/run_outcome.dart';
import 'package:sampai_gajian/core/engine/run_report_builder.dart';
import 'package:sampai_gajian/core/engine/run_start.dart';

import 'src/content_check.dart';
import 'src/content_directory.dart';
import 'src/simulation_strategy.dart';
import 'src/simulation_summary.dart';

const _levelOption = 'level';
const _runsOption = 'runs';
const _strategyOption = 'strategy';
const _contentOption = 'content';
const _firstSeedOption = 'first-seed';
const _defaultRuns = 1000;
const _defaultFirstSeed = 1;
const _usageExitCode = 64;

void main(List<String> arguments) {
  final parser = ArgParser()
    ..addOption(_levelOption, defaultsTo: '1')
    ..addOption(_runsOption, defaultsTo: '$_defaultRuns')
    ..addOption(
      _strategyOption,
      defaultsTo: SimulationStrategy.balanced.cliName,
      allowed: [for (final strategy in SimulationStrategy.values) strategy.cliName],
    )
    ..addOption(_contentOption, defaultsTo: defaultContentRootPath)
    ..addOption(_firstSeedOption, defaultsTo: '$_defaultFirstSeed');
  final ArgResults options;
  try {
    options = parser.parse(arguments);
  } on FormatException catch (exception) {
    _fail('${exception.message}\n${parser.usage}');
    return;
  }
  final levelNumber = int.tryParse(options.option(_levelOption) ?? '');
  final runCount = int.tryParse(options.option(_runsOption) ?? '');
  final firstSeed = int.tryParse(options.option(_firstSeedOption) ?? '');
  final strategy = SimulationStrategy.fromCliNameOrNull(options.option(_strategyOption) ?? '');
  final contentRootPath = options.option(_contentOption) ?? defaultContentRootPath;
  if (levelNumber == null || runCount == null || runCount < 1 || firstSeed == null) {
    _fail('--level, --runs, dan --first-seed harus angka bulat positif\n${parser.usage}');
    return;
  }
  if (strategy == null) {
    _fail(parser.usage);
    return;
  }
  final content = _loadContent(contentRootPath);
  if (content == null) {
    return;
  }
  _runSimulation(
    content: content,
    levelNumber: levelNumber,
    runCount: runCount,
    firstSeed: firstSeed,
    strategy: strategy,
  );
}

ContentBundle? _loadContent(String contentRootPath) {
  final files = readContentDirectory(contentRootPath);
  if (files == null) {
    _fail('folder konten $contentRootPath tidak ada. Pakai --content test/fixtures/content');
    return null;
  }
  switch (loadContentBundle(files)) {
    case ContentLoaded(:final bundle):
      return bundle;
    case ContentLoadFailed(:final problems):
      _fail(problems.map((problem) => problem.describe()).join('\n'));
      return null;
  }
}

void _runSimulation({
  required ContentBundle content,
  required int levelNumber,
  required int runCount,
  required int firstSeed,
  required SimulationStrategy strategy,
}) {
  final level = content.levels.where((level) => level.number == levelNumber).firstOrNull;
  if (level == null) {
    _fail('level $levelNumber tidak ada di konten');
    return;
  }
  final outcomes = <RunOutcome>[];
  var failedRunCount = 0;
  RunStartFailure? lastStartFailure;
  for (var seed = firstSeed; seed < firstSeed + runCount; seed++) {
    switch (startRun(content: content, levelId: level.id, seed: seed)) {
      case RunStarted(:final state):
        final playthrough = playUntilEnd(state: state, content: content, policy: strategy.policy);
        if (playthrough.rejection != null) {
          failedRunCount++;
        }
        outcomes.add(outcomeOf(playthrough.finalState, content));
      case RunStartFailed(:final reason):
        failedRunCount++;
        lastStartFailure = reason;
    }
  }
  stdout.writeln('Level $levelNumber, strategi ${strategy.cliName}, seed $firstSeed..');
  if (lastStartFailure != null) {
    stdout.writeln('Ronde tidak bisa dimulai: ${lastStartFailure.name}');
  }
  SimulationSummary(outcomes, failedRunCount: failedRunCount).describe().forEach(stdout.writeln);
}

void _fail(String message) {
  stderr.writeln('simulate: $message');
  exitCode = _usageExitCode;
}
