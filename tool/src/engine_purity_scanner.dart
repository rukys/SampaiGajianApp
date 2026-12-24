import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/token.dart';
import 'package:analyzer/source/line_info.dart';

import 'rule_violation.dart';

const _forbiddenExactUris = {'dart:io', 'dart:ui', 'dart:html', 'dart:js', 'dart:js_interop'};
const _forbiddenUriPrefixes = [
  'package:flutter/',
  'package:flutter_',
  'package:material_ui/',
  'package:cupertino_ui/',
];
const _systemRandomTypeName = 'Random';
const _dateTimeTypeName = 'DateTime';
const _systemClockMemberName = 'now';

List<RuleViolation> enginePurityViolations({required String path, required String source}) {
  final parseResult = parseString(content: source, path: path, throwIfDiagnostics: false);
  final lineInfo = parseResult.lineInfo;
  return [
    ..._forbiddenDirectiveViolations(parseResult.unit, path: path, lineInfo: lineInfo),
    ..._forbiddenTokenViolations(parseResult.unit.beginToken, path: path, lineInfo: lineInfo),
  ];
}

bool isForbiddenEngineUri(String uri) {
  return _forbiddenExactUris.contains(uri) || _forbiddenUriPrefixes.any(uri.startsWith);
}

List<RuleViolation> _forbiddenDirectiveViolations(
  CompilationUnit unit, {
  required String path,
  required LineInfo lineInfo,
}) {
  return [
    for (final directive in unit.directives.whereType<NamespaceDirective>())
      if (directive.uri.stringValue case final uri? when isForbiddenEngineUri(uri))
        RuleViolation(
          path: path,
          lineNumber: lineInfo.getLocation(directive.offset).lineNumber,
          message: 'mesin game tidak boleh memakai $uri',
        ),
  ];
}

List<RuleViolation> _forbiddenTokenViolations(
  Token firstToken, {
  required String path,
  required LineInfo lineInfo,
}) {
  final violations = <RuleViolation>[];
  Token? token = firstToken;
  while (token != null && !token.isEof) {
    final message = _forbiddenUsageMessageOrNull(token);
    if (message != null) {
      violations.add(
        RuleViolation(
          path: path,
          lineNumber: lineInfo.getLocation(token.offset).lineNumber,
          message: message,
        ),
      );
    }
    token = token.next;
  }
  return violations;
}

String? _forbiddenUsageMessageOrNull(Token token) {
  if (token.type != TokenType.IDENTIFIER) {
    return null;
  }
  if (token.lexeme == _systemRandomTypeName) {
    return 'mesin game tidak boleh memakai Random, pakai RunRng';
  }
  if (_isSystemClockAccess(token)) {
    return 'mesin game tidak boleh memakai DateTime.now';
  }
  return null;
}

bool _isSystemClockAccess(Token token) {
  final period = token.next;
  final member = period?.next;
  return token.lexeme == _dateTimeTypeName &&
      period?.type == TokenType.PERIOD &&
      member?.lexeme == _systemClockMemberName;
}
