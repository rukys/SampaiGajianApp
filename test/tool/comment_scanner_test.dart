import 'package:test/test.dart';

import '../../tool/src/comment_scanner.dart';

const _samplePath = 'sample.dart';

List<int> _dartCommentLines(String source) {
  return dartCommentViolations(
    path: _samplePath,
    source: source,
  ).map((violation) => violation.lineNumber).toList();
}

void main() {
  group('dartCommentViolations', () {
    test('accepts code without comments', () {
      expect(_dartCommentLines('const salaryRupiah = 1;\n'), isEmpty);
    });

    test('ignores comment markers inside string literals', () {
      const source = '''
const link = 'https://contoh.id/a';
const block = "/* bukan komentar */";
const raw = r'// juga bukan';
const multiline = """
// tetap string
""";
''';
      expect(_dartCommentLines(source), isEmpty);
    });

    test('reports line, block, and doc comments with their line numbers', () {
      const source = '''
const first = 1;
// komentar baris
const second = 2; /* komentar blok */
/// komentar dokumentasi
const third = 3;
''';
      expect(_dartCommentLines(source), [2, 3, 4]);
    });

    test('reports comments inside string interpolation', () {
      const source = r'''
const name = 'a';
final text = '${name /* sisipan */}';
''';
      expect(_dartCommentLines(source), [2]);
    });

    test('reports lint suppression comments', () {
      const source = '''
// ignore_for_file: avoid_print
const value = 1;
''';
      expect(_dartCommentLines(source), [1]);
    });
  });

  group('svgCommentViolations', () {
    test('reports every svg comment with its line number', () {
      const source = '<svg>\n<!-- a -->\n<path/>\n<!-- b -->\n</svg>';
      final lineNumbers = svgCommentViolations(
        path: 'sample.svg',
        source: source,
      ).map((violation) => violation.lineNumber);
      expect(lineNumbers, [2, 4]);
    });

    test('accepts svg without comments', () {
      expect(svgCommentViolations(path: 'sample.svg', source: '<svg><path/></svg>'), isEmpty);
    });
  });
}
