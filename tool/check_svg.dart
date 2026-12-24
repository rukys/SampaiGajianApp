import 'dart:io';

import 'src/project_files.dart';
import 'src/rule_violation.dart';
import 'src/svg_rules.dart';

const _svgRootPath = 'assets/svg';
const _palettePath = 'tool/palette.json';
const _svgExtension = '.svg';

void main() {
  final paletteColors = paletteColorsFromJson(File(_palettePath).readAsStringSync());
  final rootPrefix = '$_svgRootPath/';
  final violations = [
    for (final file in filesWithExtensionUnder(_svgRootPath, _svgExtension))
      ...svgViolations(
        relativePath: forwardSlashPath(file.path).replaceFirst(rootPrefix, ''),
        source: file.readAsStringSync(),
        byteLength: file.lengthSync(),
        paletteColors: paletteColors,
      ),
  ];
  reportViolations(toolName: 'check_svg', violations: violations);
}
