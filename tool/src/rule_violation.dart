import 'dart:io';

class RuleViolation {
  const RuleViolation({required this.path, required this.lineNumber, required this.message});

  final String path;
  final int lineNumber;
  final String message;

  String describe() => '$path:$lineNumber: $message';
}

void reportViolations({required String toolName, required List<RuleViolation> violations}) {
  if (violations.isEmpty) {
    stdout.writeln('$toolName: OK');
    return;
  }
  for (final violation in violations) {
    stderr.writeln(violation.describe());
  }
  stderr.writeln('$toolName: ${violations.length} pelanggaran');
  exitCode = 1;
}
