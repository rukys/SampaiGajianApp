import 'dart:io';

import 'package:sampai_gajian/core/content/content_files.dart';

import 'project_files.dart';

const jsonFileExtension = '.json';

ContentFiles? readContentDirectory(String rootPath) {
  final root = Directory(rootPath);
  if (!root.existsSync()) {
    return null;
  }
  final eventsRootPath = '$rootPath/${ContentFiles.eventsDirectory}';
  return ContentFiles(
    levelsJson: _readRequired(rootPath, ContentFiles.levelsPath),
    endingsJson: _readRequired(rootPath, ContentFiles.endingsPath),
    temptationsJson: _readRequired(rootPath, ContentFiles.temptationsPath),
    sourcesJson: _readRequired(rootPath, ContentFiles.sourcesPath),
    cityJson: _readOptional(rootPath, ContentFiles.cityPath),
    helpJson: _readOptional(rootPath, ContentFiles.helpPath),
    plansJson: _readOptional(rootPath, ContentFiles.plansPath),
    eventJsonByPath: {
      for (final file in filesWithExtensionUnder(eventsRootPath, jsonFileExtension))
        _relativePath(rootPath, file.path): file.readAsStringSync(),
    },
  );
}

Set<String> svgNamesUnder(String rootPath) {
  const svgExtension = '.svg';
  return {
    for (final file in filesWithExtensionUnder(rootPath, svgExtension))
      _relativePath(rootPath, file.path).replaceFirst(RegExp(r'\.svg$'), ''),
  };
}

String _readRequired(String rootPath, String relativePath) {
  return _readOptional(rootPath, relativePath) ?? '';
}

String? _readOptional(String rootPath, String relativePath) {
  final file = File('$rootPath/$relativePath');
  return file.existsSync() ? file.readAsStringSync() : null;
}

String _relativePath(String rootPath, String filePath) {
  final normalizedRoot = forwardSlashPath(rootPath);
  final normalizedFile = forwardSlashPath(filePath);
  final prefix = normalizedRoot.endsWith('/') ? normalizedRoot : '$normalizedRoot/';
  return normalizedFile.startsWith(prefix)
      ? normalizedFile.substring(prefix.length)
      : normalizedFile;
}
