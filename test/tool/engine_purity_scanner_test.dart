import 'package:test/test.dart';

import '../../tool/src/engine_purity_scanner.dart';

List<String> _violationMessages(String source) {
  return enginePurityViolations(
    path: 'engine.dart',
    source: source,
  ).map((violation) => violation.message).toList();
}

void main() {
  group('enginePurityViolations', () {
    test('accepts pure dart code', () {
      const source = '''
import 'dart:math' show max;
import 'package:sampai_gajian/core/rng/run_rng.dart';

int highest(int first, int second) => max(first, second);
''';
      expect(_violationMessages(source), isEmpty);
    });

    test('rejects flutter, material_ui, and dart:io imports', () {
      const source = '''
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'dart:io';
''';
      expect(_violationMessages(source), hasLength(3));
    });

    test('rejects system random', () {
      const source = '''
import 'dart:math';

final rng = Random(1);
''';
      expect(_violationMessages(source), [contains('Random')]);
    });

    test('rejects system clock', () {
      const source = 'final today = DateTime.now();\n';
      expect(_violationMessages(source), [contains('DateTime.now')]);
    });

    test('ignores forbidden names inside strings', () {
      const source = "const note = 'Random dan DateTime.now';\n";
      expect(_violationMessages(source), isEmpty);
    });

    test('accepts other DateTime members', () {
      const source = 'final epoch = DateTime.utc(1970);\n';
      expect(_violationMessages(source), isEmpty);
    });
  });
}
