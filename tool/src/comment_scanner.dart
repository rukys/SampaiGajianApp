import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/token.dart';
import 'package:analyzer/source/line_info.dart';

import 'rule_violation.dart';

const _svgCommentOpening = '<!--';

List<RuleViolation> dartCommentViolations({required String path, required String source}) {
  final parseResult = parseString(content: source, path: path, throwIfDiagnostics: false);
  final violations = <RuleViolation>[];
  Token? token = parseResult.unit.beginToken;
  while (token != null) {
    violations.addAll(
      _violationsForCommentsBefore(token, path: path, lineInfo: parseResult.lineInfo),
    );
    if (token.isEof) {
      break;
    }
    token = token.next;
  }
  return violations;
}

List<RuleViolation> svgCommentViolations({required String path, required String source}) {
  final lineInfo = LineInfo.fromContent(source);
  final violations = <RuleViolation>[];
  var searchStart = 0;
  while (true) {
    final commentOffset = source.indexOf(_svgCommentOpening, searchStart);
    if (commentOffset < 0) {
      return violations;
    }
    violations.add(
      RuleViolation(
        path: path,
        lineNumber: lineInfo.getLocation(commentOffset).lineNumber,
        message: 'komentar SVG dilarang',
      ),
    );
    searchStart = commentOffset + _svgCommentOpening.length;
  }
}

List<RuleViolation> _violationsForCommentsBefore(
  Token token, {
  required String path,
  required LineInfo lineInfo,
}) {
  final violations = <RuleViolation>[];
  Token? comment = token.precedingComments;
  while (comment != null) {
    violations.add(
      RuleViolation(
        path: path,
        lineNumber: lineInfo.getLocation(comment.offset).lineNumber,
        message: 'komentar dilarang: ${_firstLineOf(comment.lexeme)}',
      ),
    );
    comment = comment.next;
  }
  return violations;
}

String _firstLineOf(String text) => text.split('\n').first.trim();
