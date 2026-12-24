import 'dart:io';

import 'package:test/test.dart';

import '../../tool/src/project_files.dart';
import '../../tool/src/svg_rules.dart';

const _ink = '#24150A';
const _palette = {_ink, '#FFBD2F'};

List<String> _messagesFor(String source, {String relativePath = 'level_icons/star.svg'}) {
  return [
    for (final violation in svgViolations(
      relativePath: relativePath,
      source: source,
      byteLength: source.length,
      paletteColors: _palette,
    ))
      violation.message,
  ];
}

String _icon(String body) =>
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 48 48">$body</svg>';

void main() {
  group('svgViolations', () {
    test('a clean icon has no violations', () {
      expect(
        _messagesFor(_icon('<rect width="4" height="4" fill="#FFBD2F" stroke="$_ink"/>')),
        isEmpty,
      );
    });

    test('currentColor and none are allowed colors', () {
      expect(_messagesFor(_icon('<path d="M0 0h4" fill="currentColor" stroke="none"/>')), isEmpty);
    });

    test('a color outside the palette is reported', () {
      expect(_messagesFor(_icon('<rect fill="#123456"/>')), [contains('#123456')]);
    });

    test('a text element is reported', () {
      expect(_messagesFor(_icon('<text>Rp</text>')), [contains('<text>')]);
    });

    test('script and image elements are reported', () {
      expect(_messagesFor(_icon('<script/><image/>')), hasLength(2));
    });

    test('an event attribute is reported', () {
      expect(_messagesFor(_icon('<rect onclick="x()"/>')), [contains('onclick')]);
    });

    test('a link attribute is reported', () {
      expect(_messagesFor(_icon('<path href="other.svg"/>')), [contains('href')]);
    });

    test('a style attribute is reported', () {
      expect(_messagesFor(_icon('<rect style="fill:#FFBD2F"/>')), [contains('style')]);
    });

    test('the viewBox must match the asset folder', () {
      final source = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"/>';
      expect(_messagesFor(source), [contains('0 0 48 48')]);
    });

    test('an unknown folder is reported', () {
      expect(_messagesFor(_icon(''), relativePath: 'misc/star.svg'), [contains('misc')]);
    });

    test('a file name with capitals is reported', () {
      expect(_messagesFor(_icon(''), relativePath: 'level_icons/Star.svg'), [
        contains('nama file'),
      ]);
    });

    test('an id must start with the file name', () {
      final source = _icon('<defs><clipPath id="clip"><rect/></clipPath></defs>');
      expect(_messagesFor(source), [contains('star_')]);
    });

    test('a gradient reference must point to an id in the same file', () {
      final source = _icon(
        '<defs><linearGradient id="star_sky"><stop stop-color="$_ink"/></linearGradient></defs>'
        '<rect fill="url(#star_sky)"/><rect fill="url(#star_missing)"/>',
      );
      expect(_messagesFor(source), [contains('star_missing')]);
    });

    test('a file over the size limit is reported', () {
      final source = _icon('');
      final violations = svgViolations(
        relativePath: 'level_icons/star.svg',
        source: source,
        byteLength: maxSvgFileBytes + 1,
        paletteColors: _palette,
      );
      expect(violations.single.message, contains('melebihi'));
    });

    test('broken XML is reported', () {
      expect(_messagesFor('<svg'), [contains('tidak bisa dibaca')]);
    });
  });

  group('paletteColorsFromJson', () {
    test('collects ui and illustration colors in upper case', () {
      const json =
          '{"status": {"ui": "approved"}, "ui": {"ink": "#24150a"}, '
          '"illustration": {"skin": "#F6D2AE"}}';
      expect(paletteColorsFromJson(json), {'#24150A', '#F6D2AE'});
    });
  });

  test('every SVG asset in the repo passes check_svg', () {
    final palette = paletteColorsFromJson(File('tool/palette.json').readAsStringSync());
    final violations = [
      for (final file in filesWithExtensionUnder('assets/svg', '.svg'))
        ...svgViolations(
          relativePath: forwardSlashPath(file.path).replaceFirst('assets/svg/', ''),
          source: file.readAsStringSync(),
          byteLength: file.lengthSync(),
          paletteColors: palette,
        ),
    ];
    expect([for (final violation in violations) violation.describe()], isEmpty);
  });
}
