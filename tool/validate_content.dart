import 'dart:io';

import 'package:args/args.dart';

import 'src/content_check.dart';

const _rootOption = 'root';
const _svgRootOption = 'svg-root';
const _releaseFlag = 'release';

void main(List<String> arguments) {
  final parser = ArgParser()
    ..addOption(_rootOption, defaultsTo: defaultContentRootPath)
    ..addOption(_svgRootOption, defaultsTo: defaultSvgRootPath)
    ..addFlag(_releaseFlag, negatable: false);
  final options = parser.parse(arguments);
  final contentRootPath = options.option(_rootOption) ?? defaultContentRootPath;
  final check = checkContentDirectory(
    contentRootPath: contentRootPath,
    svgRootPath: options.option(_svgRootOption) ?? defaultSvgRootPath,
    isReleaseBuild: options.flag(_releaseFlag),
  );
  if (!check.isContentPresent) {
    stdout.writeln('validate_content: $contentRootPath belum ada, tidak ada konten yang diperiksa');
    return;
  }
  for (final problem in check.problems) {
    (problem.isError ? stderr : stdout).writeln(problem.describe());
  }
  final errorCount = check.problems.where((problem) => problem.isError).length;
  final warningCount = check.problems.length - errorCount;
  if (check.hasErrors) {
    stderr.writeln('validate_content: $errorCount error, $warningCount peringatan');
    exitCode = 1;
    return;
  }
  stdout.writeln('validate_content: OK ($warningCount peringatan)');
}
