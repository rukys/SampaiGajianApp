import 'dart:convert';

import 'package:xml/xml.dart';

import 'rule_violation.dart';

const maxSvgFileBytes = 30 * 1024;

const svgViewBoxByFolder = {
  'characters': '0 0 512 512',
  'supporting': '0 0 256 256',
  'events': '0 0 360 240',
  'app_icons': '0 0 48 48',
  'status_icons': '0 0 24 24',
  'level_icons': '0 0 48 48',
  'endings': '0 0 360 480',
  'report_icons': '0 0 48 48',
  'landmarks': '0 0 96 96',
  'scenery': '0 0 360 240',
  'goals': '0 0 360 240',
};

const _allowedElements = {
  'svg',
  'defs',
  'stop',
  'path',
  'rect',
  'circle',
  'ellipse',
  'line',
  'polyline',
  'polygon',
  'g',
  'linearGradient',
  'radialGradient',
  'clipPath',
};
const _colorAttributes = {'fill', 'stroke', 'stop-color', 'color'};
const _linkAttributes = {'href', 'xlink:href'};
const _forbiddenAttributes = {'style'};
const _keywordColors = {'none', 'currentColor'};
const _eventAttributePrefix = 'on';
const _fileLineNumber = 1;

final _namePattern = RegExp(r'^[a-z0-9_]+$');
final _svgFileNamePattern = RegExp(r'^[a-z0-9_]+\.svg$');
final _localReferencePattern = RegExp(r'^url\(#([a-z0-9_]+)\)$');

Set<String> paletteColorsFromJson(String paletteJson) {
  final decoded = jsonDecode(paletteJson);
  if (decoded is! Map<String, Object?>) {
    throw const FormatException('palette.json harus berupa objek');
  }
  return {
    for (final group in [decoded['ui'], decoded['illustration']])
      if (group is Map<String, Object?>)
        for (final value in group.values)
          if (value is String) value.toUpperCase(),
  };
}

List<RuleViolation> svgViolations({
  required String relativePath,
  required String source,
  required int byteLength,
  required Set<String> paletteColors,
}) {
  final checker = _SvgChecker(relativePath: relativePath, paletteColors: paletteColors);
  checker
    ..checkLocation()
    ..checkSize(byteLength);
  final XmlDocument document;
  try {
    document = XmlDocument.parse(source);
  } on XmlException catch (error) {
    checker.report('SVG tidak bisa dibaca: ${error.message}');
    return checker.violations;
  }
  checker
    ..checkRoot(document.rootElement)
    ..checkElements(document);
  return checker.violations;
}

class _SvgChecker {
  _SvgChecker({required this.relativePath, required this.paletteColors});

  final String relativePath;
  final Set<String> paletteColors;
  final violations = <RuleViolation>[];

  List<String> get _segments => relativePath.split('/');

  String get _fileStem => _segments.last.replaceFirst(RegExp(r'\.svg$'), '');

  void report(String message) {
    violations.add(
      RuleViolation(path: relativePath, lineNumber: _fileLineNumber, message: message),
    );
  }

  void checkLocation() {
    final segments = _segments;
    if (segments.length != 2) {
      report('SVG harus berada tepat satu folder di bawah assets/svg');
      return;
    }
    final [folder, fileName] = segments;
    if (!svgViewBoxByFolder.containsKey(folder)) {
      report('folder "$folder" tidak dikenal');
    }
    if (!_svgFileNamePattern.hasMatch(fileName)) {
      report('nama file harus huruf kecil, angka, dan garis bawah');
    }
  }

  void checkSize(int byteLength) {
    if (byteLength > maxSvgFileBytes) {
      report('ukuran $byteLength byte melebihi batas $maxSvgFileBytes byte');
    }
  }

  void checkRoot(XmlElement root) {
    if (root.localName != 'svg') {
      report('elemen paling luar harus svg');
      return;
    }
    final expectedViewBox = svgViewBoxByFolder[_segments.first];
    if (expectedViewBox == null) {
      return;
    }
    final viewBox = root.getAttribute('viewBox');
    if (viewBox != expectedViewBox) {
      report('viewBox harus "$expectedViewBox", bukan "${viewBox ?? 'kosong'}"');
    }
  }

  void checkElements(XmlDocument document) {
    final declaredIds = {
      for (final element in document.descendantElements) ?element.getAttribute('id'),
    };
    for (final element in document.descendantElements) {
      if (!_allowedElements.contains(element.localName)) {
        report('elemen <${element.localName}> tidak diizinkan');
      }
      for (final attribute in element.attributes) {
        _checkAttribute(attribute, declaredIds);
      }
    }
  }

  void _checkAttribute(XmlAttribute attribute, Set<String> declaredIds) {
    final name = attribute.name.qualified;
    final value = attribute.value.trim();
    if (name.startsWith(_eventAttributePrefix)) {
      report('atribut event "$name" dilarang');
    } else if (_linkAttributes.contains(name)) {
      report('tautan "$name" dilarang');
    } else if (_forbiddenAttributes.contains(name)) {
      report('atribut "$name" dilarang, pakai atribut presentasi');
    } else if (name == 'id') {
      _checkId(value);
    } else if (_colorAttributes.contains(name)) {
      _checkColor(name: name, value: value, declaredIds: declaredIds);
    } else if (name == 'clip-path') {
      _checkReference(name: name, value: value, declaredIds: declaredIds);
    }
  }

  void _checkId(String id) {
    if (!_namePattern.hasMatch(id) || !id.startsWith('${_fileStem}_')) {
      report('id "$id" harus diawali "${_fileStem}_" dan memakai huruf kecil');
    }
  }

  void _checkColor({
    required String name,
    required String value,
    required Set<String> declaredIds,
  }) {
    if (_keywordColors.contains(value) || paletteColors.contains(value.toUpperCase())) {
      return;
    }
    if (_localReferencePattern.hasMatch(value)) {
      _checkReference(name: name, value: value, declaredIds: declaredIds);
      return;
    }
    report('warna "$value" di atribut $name tidak ada di palet');
  }

  void _checkReference({
    required String name,
    required String value,
    required Set<String> declaredIds,
  }) {
    final referencedId = _localReferencePattern.firstMatch(value)?.group(1);
    if (referencedId == null || !declaredIds.contains(referencedId)) {
      report('$name merujuk "$value" yang tidak ada di file ini');
    }
  }
}
