import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'game_settings.dart';
import 'settings_providers.dart';

class SettingsController extends AsyncNotifier<GameSettings> {
  @override
  Future<GameSettings> build() async {
    return await ref.read(settingsStoreProvider).load() ?? const GameSettings();
  }

  Future<void> change(GameSettings Function(GameSettings current) update) async {
    final updated = update(await future);
    state = AsyncData(updated);
    await ref.read(settingsStoreProvider).save(updated);
  }
}
