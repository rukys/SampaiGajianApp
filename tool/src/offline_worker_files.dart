import 'dart:convert';

const offlineWorkerPath = 'offline_worker.js';
const missingBuildFiles = 'const buildFiles = null;';
const _rendererFolder = 'canvaskit/';
const _pathsNeverStored = {
  offlineWorkerPath,
  'index.html',
  'flutter_service_worker.js',
  '.last_build_id',
};
const _extensionsNeverStored = ['.symbols', '.map'];
const _fingerprintMultiplier = 31;
const _fingerprintMask = 0x7fffffff;
const _fingerprintRadix = 36;

class OfflineWorkerFiles {
  OfflineWorkerFiles({required this.version, required List<String> paths})
    : corePaths = List.unmodifiable(paths.where((path) => !path.startsWith(_rendererFolder))),
      rendererPaths = List.unmodifiable(paths.where((path) => path.startsWith(_rendererFolder)));

  factory OfflineWorkerFiles.fromBuild(Map<String, List<int>> bytesByPath) {
    final sortedPaths = bytesByPath.keys.toList()..sort();
    return OfflineWorkerFiles(
      version: _versionOf(sortedPaths, bytesByPath),
      paths: sortedPaths.where(_isStored).toList(),
    );
  }

  final String version;
  final List<String> corePaths;
  final List<String> rendererPaths;

  String insertedInto(String workerSource) {
    if (!workerSource.contains(missingBuildFiles)) {
      throw const FormatException('$offlineWorkerPath tidak berisi "$missingBuildFiles"');
    }
    final listing = jsonEncode({'version': version, 'core': corePaths, 'renderer': rendererPaths});
    return workerSource.replaceFirst(missingBuildFiles, 'const buildFiles = $listing;');
  }
}

bool _isStored(String path) =>
    !_pathsNeverStored.contains(path) && !_extensionsNeverStored.any(path.endsWith);

String _versionOf(List<String> sortedPaths, Map<String, List<int>> bytesByPath) {
  var fingerprint = 0;
  for (final path in sortedPaths) {
    for (final byte in [...utf8.encode(path), ...?bytesByPath[path]]) {
      fingerprint = (fingerprint * _fingerprintMultiplier + byte) & _fingerprintMask;
    }
  }
  return fingerprint.toRadixString(_fingerprintRadix);
}
