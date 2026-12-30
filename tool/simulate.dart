import 'dart:io';
import 'dart:isolate';

import 'package:args/args.dart';
import 'package:sampai_gajian/core/content/content_bundle.dart';
import 'package:sampai_gajian/core/content/content_load_result.dart';
import 'package:sampai_gajian/core/content/content_loader.dart';
import 'package:sampai_gajian/core/content/level_definition.dart';

import 'src/content_check.dart';
import 'src/content_directory.dart';
import 'src/simulated_run.dart';
import 'src/simulation_strategy.dart';
import 'src/simulation_summary.dart';

const _levelOption = 'level';
const _runsOption = 'runs';
const _strategyOption = 'strategy';
const _contentOption = 'content';
const _firstSeedOption = 'first-seed';
const _allValue = 'all';
const _defaultRuns = 1000;
const _defaultFirstSeed = 1;
const _usageExitCode = 64;
const _spareProcessors = 2;

Future<void> main(List<String> arguments) async {
  final parser = ArgParser()
    ..addOption(_levelOption, defaultsTo: '1')
    ..addOption(_runsOption, defaultsTo: '$_defaultRuns')
    ..addOption(
      _strategyOption,
      defaultsTo: SimulationStrategy.balanced.cliName,
      allowed: [for (final strategy in SimulationStrategy.values) strategy.cliName, _allValue],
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
  final runCount = int.tryParse(options.option(_runsOption) ?? '');
  final firstSeed = int.tryParse(options.option(_firstSeedOption) ?? '');
  if (runCount == null || runCount < 1 || firstSeed == null) {
    _fail('--runs dan --first-seed harus angka bulat positif\n${parser.usage}');
    return;
  }
  final content = _loadContent(options.option(_contentOption) ?? defaultContentRootPath);
  if (content == null) {
    return;
  }
  final levelName = options.option(_levelOption) ?? '';
  final levels = _levelsNamed(levelName, content);
  if (levels.isEmpty) {
    _fail('level $levelName tidak ada di konten');
    return;
  }
  final simulations = [
    for (final level in levels)
      for (final strategy in _strategiesNamed(options.option(_strategyOption) ?? ''))
        _Simulation(level: level, strategy: strategy, firstSeed: firstSeed, runCount: runCount),
  ];
  await _runSimulations(simulations, content);
}

List<LevelDefinition> _levelsNamed(String levelName, ContentBundle content) {
  return [
    for (final level in content.levels)
      if (levelName == _allValue || '${level.number}' == levelName) level,
  ];
}

List<SimulationStrategy> _strategiesNamed(String strategyName) {
  return [
    for (final strategy in SimulationStrategy.values)
      if (strategyName == _allValue || strategy.cliName == strategyName) strategy,
  ];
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

class _Simulation {
  const _Simulation({
    required this.level,
    required this.strategy,
    required this.firstSeed,
    required this.runCount,
  });

  final LevelDefinition level;
  final SimulationStrategy strategy;
  final int firstSeed;
  final int runCount;

  List<String> describeResults(ContentBundle content) {
    final batch = simulateRuns(
      content: content,
      levelId: level.id,
      policy: strategy.policy,
      freeActionPolicy: strategy.freeActionPolicy(content),
      firstSeed: firstSeed,
      runCount: runCount,
    );
    return [
      'Level ${level.number}, strategi ${strategy.cliName}, seed $firstSeed..',
      ...SimulationSummary(batch).describe().map((line) => '  $line'),
    ];
  }
}

Future<void> _runSimulations(List<_Simulation> simulations, ContentBundle content) async {
  final workerCount = (Platform.numberOfProcessors - _spareProcessors).clamp(1, simulations.length);
  final descriptions = List<List<String>>.filled(simulations.length, const []);
  var nextIndex = 0;
  Future<void> work() async {
    while (nextIndex < simulations.length) {
      final simulationIndex = nextIndex++;
      final simulation = simulations[simulationIndex];
      descriptions[simulationIndex] = await _describeInIsolate(simulation, content);
    }
  }

  await Future.wait([for (var worker = 0; worker < workerCount; worker++) work()]);
  for (final lines in descriptions) {
    lines.forEach(stdout.writeln);
  }
}

Future<List<String>> _describeInIsolate(_Simulation simulation, ContentBundle content) {
  return Isolate.run(() => simulation.describeResults(content));
}

void _fail(String message) {
  stderr.writeln('simulate: $message');
  exitCode = _usageExitCode;
}
