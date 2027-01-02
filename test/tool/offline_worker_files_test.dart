@TestOn('vm')
library;

import 'dart:io';

import 'package:test/test.dart';

import '../../tool/src/offline_worker_files.dart';

Map<String, List<int>> _build({int mainByte = 1}) => {
  'index.html': [1],
  'main.dart.js': [mainByte],
  'assets/assets/audio/tap.wav': [2],
  'canvaskit/canvaskit.wasm': [3],
  'canvaskit/canvaskit.js.symbols': [4],
  'flutter.js.map': [5],
  'flutter_service_worker.js': [6],
  '.last_build_id': [7],
  offlineWorkerPath: [8],
};

void main() {
  group('OfflineWorkerFiles', () {
    test('stores the game files and keeps the renderer apart', () {
      final files = OfflineWorkerFiles.fromBuild(_build());

      expect(files.corePaths, ['assets/assets/audio/tap.wav', 'main.dart.js']);
      expect(files.rendererPaths, ['canvaskit/canvaskit.wasm']);
    });

    test('a changed file gives a new version', () {
      final first = OfflineWorkerFiles.fromBuild(_build());

      expect(OfflineWorkerFiles.fromBuild(_build()).version, first.version);
      expect(OfflineWorkerFiles.fromBuild(_build(mainByte: 9)).version, isNot(first.version));
    });

    test('the listing replaces the empty one in the real worker', () {
      final source = File('web/$offlineWorkerPath').readAsStringSync();
      final filled = OfflineWorkerFiles.fromBuild(_build()).insertedInto(source);

      expect(filled, isNot(contains(missingBuildFiles)));
      expect(filled, contains('"renderer":["canvaskit/canvaskit.wasm"]'));
    });

    test('a worker without a place for the listing is refused', () {
      expect(
        () => OfflineWorkerFiles.fromBuild(_build()).insertedInto('const files = null;'),
        throwsFormatException,
      );
    });
  });
}
