import 'dart:io';

const _generatedDartSuffixes = ['.g.dart', '.freezed.dart'];
const _generatedDartDirectories = ['lib/l10n/generated/'];
const dartFileExtension = '.dart';

List<File> filesWithExtensionUnder(String rootPath, String extension) {
  final rootDirectory = Directory(rootPath);
  if (!rootDirectory.existsSync()) {
    return const [];
  }
  final matchingFiles = rootDirectory
      .listSync(recursive: true)
      .whereType<File>()
      .where((file) => file.path.endsWith(extension))
      .toList();
  matchingFiles.sort((first, second) => first.path.compareTo(second.path));
  return matchingFiles;
}

List<File> handWrittenDartFilesUnder(List<String> rootPaths) {
  return [
    for (final rootPath in rootPaths)
      ...filesWithExtensionUnder(
        rootPath,
        dartFileExtension,
      ).where((file) => !isGeneratedDartPath(forwardSlashPath(file.path))),
  ];
}

bool isGeneratedDartPath(String path) {
  return _generatedDartSuffixes.any(path.endsWith) || _generatedDartDirectories.any(path.contains);
}

String forwardSlashPath(String path) => path.replaceAll(r'\', '/');
