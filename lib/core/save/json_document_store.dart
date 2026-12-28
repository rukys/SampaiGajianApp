import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

import 'key_value_store.dart';

const _schemaVersionKey = 'schemaVersion';
const _dataKey = 'data';

class JsonDocumentStore<T> {
  const JsonDocumentStore({
    required this.store,
    required this.key,
    required this.schemaVersion,
    required this.fromJson,
    required this.toJson,
  });

  final KeyValueStore store;
  final String key;
  final int schemaVersion;
  final T Function(Map<String, Object?> json) fromJson;
  final Map<String, Object?> Function(T value) toJson;

  Future<T?> load() async {
    final raw = await store.readString(key);
    if (raw == null) {
      return null;
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded
          case {_schemaVersionKey: final int version, _dataKey: final Map<String, Object?> data}
          when version == schemaVersion) {
        return fromJson(data);
      }
    } on FormatException {
      await store.remove(key);
      return null;
    } on CheckedFromJsonException {
      await store.remove(key);
      return null;
    }
    await store.remove(key);
    return null;
  }

  Future<void> save(T value) {
    return store.writeString(
      key,
      jsonEncode({_schemaVersionKey: schemaVersion, _dataKey: toJson(value)}),
    );
  }

  Future<void> delete() => store.remove(key);
}
