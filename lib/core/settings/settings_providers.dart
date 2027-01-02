import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../platform/haptic_service.dart';
import '../platform/image_sharer.dart';
import '../platform/sound_service.dart';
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

final imageSharerProvider = Provider<ImageSharer>((ref) => const PlatformImageSharer());

final soundPlayerProvider = Provider<SoundPlayer>((ref) {
  final service = SoundService();
  ref.onDispose(service.dispose);
  return service;
});

final gameSoundProvider = Provider<void Function(GameSound)>((ref) {
  final isSoundOn = ref.watch(settingsProvider).value?.isSoundOn ?? true;
  final player = ref.watch(soundPlayerProvider);
  return isSoundOn ? player.play : (sound) {};
});

final isCityMovingProvider = Provider<bool>(
  (ref) => ref.watch(settingsProvider).value?.isCityMoving ?? false,
);

final unlockAllLevelsProvider = Provider<bool>(
  (ref) => ref.watch(settingsProvider).value?.unlockAllLevels ?? false,
);

final buttonFeedbackProvider = Provider<VoidCallback>((ref) {
  final isVibrationOn = ref.watch(settingsProvider).value?.isVibrationOn ?? true;
  final haptics = ref.watch(hapticServiceProvider);
  final playSound = ref.watch(gameSoundProvider);
  return () {
    if (isVibrationOn) {
      haptics.light();
    }
    playSound(GameSound.tap);
  };
});

final strongFeedbackProvider = Provider<VoidCallback>((ref) {
  final isVibrationOn = ref.watch(settingsProvider).value?.isVibrationOn ?? true;
  final haptics = ref.watch(hapticServiceProvider);
  return isVibrationOn ? haptics.medium : () {};
});
