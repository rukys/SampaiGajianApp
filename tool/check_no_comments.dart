import 'src/comment_scanner.dart';
import 'src/project_files.dart';
import 'src/rule_violation.dart';

const _dartRootPaths = ['lib', 'test', 'tool'];
const _svgRootPath = 'assets/svg';
const _svgFileExtension = '.svg';

void main() {
  final violations = [
    for (final file in handWrittenDartFilesUnder(_dartRootPaths))
      ...dartCommentViolations(path: forwardSlashPath(file.path), source: file.readAsStringSync()),
    for (final file in filesWithExtensionUnder(_svgRootPath, _svgFileExtension))
      ...svgCommentViolations(path: forwardSlashPath(file.path), source: file.readAsStringSync()),
  ];
  reportViolations(toolName: 'check_no_comments', violations: violations);
}
