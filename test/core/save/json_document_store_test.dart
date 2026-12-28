import 'package:sampai_gajian/core/save/json_document_store.dart';
import 'package:sampai_gajian/core/settings/game_settings.dart';
import 'package:test/test.dart';

import '../memory_key_value_store.dart';

const _key = 'settings_test';
const _schemaVersion = 1;

JsonDocumentStore<GameSettings> _storeOn(
  MemoryKeyValueStore store, {
  int version = _schemaVersion,
}) {
  return JsonDocumentStore(
    store: store,
    key: _key,
    schemaVersion: version,
    fromJson: GameSettings.fromJson,
    toJson: (settings) => settings.toJson(),
  );
}

void main() {
  group('JsonDocumentStore', () {
    test('returns null when nothing is stored', () async {
      expect(await _storeOn(MemoryKeyValueStore()).load(), isNull);
    });

    test('loads what it saved', () async {
      final store = MemoryKeyValueStore();
      const settings = GameSettings(textSize: TextSizeOption.large, isSoundOn: false);

      await _storeOn(store).save(settings);

      expect(await _storeOn(store).load(), settings);
    });

    test('removes a document that is not JSON', () async {
      final store = MemoryKeyValueStore()..values[_key] = 'not json';

      expect(await _storeOn(store).load(), isNull);
      expect(store.values.containsKey(_key), isFalse);
    });

    test('removes a document with unknown fields', () async {
      final store = MemoryKeyValueStore()
        ..values[_key] = '{"schemaVersion":1,"data":{"surprise":true}}';

      expect(await _storeOn(store).load(), isNull);
      expect(store.values.containsKey(_key), isFalse);
    });

    test('removes a document from another schema version', () async {
      final store = MemoryKeyValueStore();
      await _storeOn(store, version: _schemaVersion + 1).save(const GameSettings());

      expect(await _storeOn(store).load(), isNull);
      expect(store.values.containsKey(_key), isFalse);
    });

    test('deletes its document', () async {
      final store = MemoryKeyValueStore();
      await _storeOn(store).save(const GameSettings());

      await _storeOn(store).delete();

      expect(store.values.containsKey(_key), isFalse);
    });
  });
}
