import 'src/engine_purity_scanner.dart';
import 'src/project_files.dart';
import 'src/rule_violation.dart';

const _pureEngineRootPaths = ['lib/core/engine', 'lib/core/rng', 'lib/core/content'];

void main() {
  final violations = [
    for (final file in handWrittenDartFilesUnder(_pureEngineRootPaths))
      ...enginePurityViolations(path: forwardSlashPath(file.path), source: file.readAsStringSync()),
  ];
  reportViolations(toolName: 'check_imports', violations: violations);
}
