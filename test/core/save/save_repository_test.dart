import 'dart:convert';

import 'package:sampai_gajian/core/save/run_save.dart';
import 'package:sampai_gajian/core/save/run_save_load.dart';
import 'package:sampai_gajian/core/save/save_repository.dart';
import 'package:sampai_gajian/core/session/run_advance.dart';
import 'package:test/test.dart';

import '../memory_key_value_store.dart';
import '../test_content.dart';

RunSave _startedSave() {
  final run = startActiveRun(
    content: testBundle(cards: [testCard('lunch')]),
    levelId: testLevelId,
    seed: 9,
  );
  expect(run, isNotNull);
  return (run ?? (throw StateError('run missing'))).toSave(contentFingerprint: 123);
}

void main() {
  test('an empty store has no saved run', () async {
    final repository = SaveRepository(MemoryKeyValueStore());
    expect(await repository.loadRun(), isA<NoRunSave>());
  });

  test('a saved run loads back the same', () async {
    final repository = SaveRepository(MemoryKeyValueStore());
    final save = _startedSave();
    await repository.saveRun(save);
    final load = await repository.loadRun();
    expect(load, isA<RunSaveLoaded>());
    expect((load as RunSaveLoaded).save, save);
  });

  test('a corrupted save is discarded and removed', () async {
    final store = MemoryKeyValueStore()..values[runSaveKey] = '{"schema_version": 1, "seed":';
    final repository = SaveRepository(store);
    expect(await repository.loadRun(), isA<RunSaveDiscarded>());
    expect(store.values.containsKey(runSaveKey), isFalse);
  });

  test('a save with missing fields is discarded', () async {
    final store = MemoryKeyValueStore()..values[runSaveKey] = '{"schema_version": 1}';
    expect(await SaveRepository(store).loadRun(), isA<RunSaveDiscarded>());
  });

  test('a save from another schema version is discarded', () async {
    final json = _startedSave().toJson()..['schema_version'] = currentRunSaveSchemaVersion + 1;
    final store = MemoryKeyValueStore()..values[runSaveKey] = jsonEncode(json);
    expect(await SaveRepository(store).loadRun(), isA<RunSaveDiscarded>());
  });

  test('deleting removes the saved run', () async {
    final store = MemoryKeyValueStore();
    final repository = SaveRepository(store);
    await repository.saveRun(_startedSave());
    await repository.deleteRun();
    expect(await repository.loadRun(), isA<NoRunSave>());
  });
}
