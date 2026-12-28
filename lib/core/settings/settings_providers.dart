import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../platform/haptic_service.dart';
import '../save/json_document_store.dart';
import '../session/session_providers.dart';
import 'game_settings.dart';
import 'settings_controller.dart';

const settingsKey = 'settings_v1';
const currentSettingsSchemaVersion = 1;

final settingsStoreProvider = Provider<JsonDocumentStore<GameSettings>>(
  (ref) => JsonDocumentStore(
    store: ref.watch(keyValueStoreProvider),
    key: settingsKey,
    schemaVersion: currentSettingsSchemaVersion,
    fromJson: GameSettings.fromJson,
    toJson: (settings) => settings.toJson(),
  ),
);

final settingsProvider = AsyncNotifierProvider<SettingsController, GameSettings>(
  SettingsController.new,
);

final hapticServiceProvider = Provider<HapticService>((ref) => const HapticService());

final buttonFeedbackProvider = Provider<VoidCallback>((ref) {
  final isVibrationOn = ref.watch(settingsProvider).value?.isVibrationOn ?? true;
  final haptics = ref.watch(hapticServiceProvider);
  return isVibrationOn ? haptics.light : () {};
});

final strongFeedbackProvider = Provider<VoidCallback>((ref) {
  final isVibrationOn = ref.watch(settingsProvider).value?.isVibrationOn ?? true;
  final haptics = ref.watch(hapticServiceProvider);
  return isVibrationOn ? haptics.medium : () {};
});
