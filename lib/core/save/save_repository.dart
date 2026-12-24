import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

import 'key_value_store.dart';
import 'run_save.dart';
import 'run_save_load.dart';

const runSaveKey = 'save_v1';

class SaveRepository {
  const SaveRepository(this._store);

  final KeyValueStore _store;

  Future<RunSaveLoad> loadRun() async {
    final encoded = await _store.readString(runSaveKey);
    if (encoded == null) {
      return const NoRunSave();
    }
    final save = _decodeOrNull(encoded);
    if (save == null || save.schemaVersion != currentRunSaveSchemaVersion) {
      await _store.remove(runSaveKey);
      return const RunSaveDiscarded();
    }
    return RunSaveLoaded(save);
  }

  Future<void> saveRun(RunSave save) {
    return _store.writeString(runSaveKey, jsonEncode(save.toJson()));
  }

  Future<void> deleteRun() => _store.remove(runSaveKey);

  RunSave? _decodeOrNull(String encoded) {
    try {
      final decoded = jsonDecode(encoded);
      if (decoded is! Map<String, Object?>) {
        return null;
      }
      return RunSave.fromJson(decoded);
    } on FormatException {
      return null;
    } on CheckedFromJsonException {
      return null;
    }
  }
}
