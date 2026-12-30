@TestOn('vm')
library;

import 'dart:io';

import 'package:test/test.dart';

const _widgetRoots = ['lib/app/widgets', 'lib/features'];

final _rawValuePatterns = {
  'spacing': RegExp(r'(EdgeInsets\.\w+\([^)]*?|SizedBox\((height|width):\s*)\b[1-9]\d*(\.\d+)?\b'),
  'font size': RegExp(r'fontSize:\s*\d'),
  'corner radius': RegExp(r'Radius\.circular\(\s*\d'),
  'color': RegExp(r'\bColor\(0x|\bColors\.(?!transparent)'),
};

void main() {
  for (final MapEntry(key: kind, value: pattern) in _rawValuePatterns.entries) {
    test('widgets take every $kind from the theme tokens', () {
      final offenders = [
        for (final root in _widgetRoots)
          for (final file in Directory(root).listSync(recursive: true).whereType<File>())
            if (file.path.endsWith('.dart'))
              for (final match in pattern.allMatches(file.readAsStringSync()))
                '${file.path}: ${match.group(0)}',
      ];
      expect(offenders, isEmpty);
    });
  }
}
