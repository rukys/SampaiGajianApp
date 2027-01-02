import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:sampai_gajian/app/router.dart';
import 'package:sampai_gajian/app/sampai_gajian_app.dart';
import 'package:sampai_gajian/core/platform/sound_service.dart';
import 'package:sampai_gajian/core/platform/image_sharer.dart';
import 'package:sampai_gajian/core/session/daily_challenge.dart';
import 'package:sampai_gajian/core/session/session_providers.dart';
import 'package:sampai_gajian/core/settings/settings_providers.dart';

import '../core/memory_key_value_store.dart';

const testRunSeed = 7;
const testToday = ChallengeDate(year: 2027, month: 1, day: 2);
const _tallViewSize = Size(480, 3200);

Future<GoRouter> pumpTestApp(
  WidgetTester tester, {
  required MemoryKeyValueStore store,
  bool includeDebugRoutes = true,
  Size viewSize = _tallViewSize,
  bool isCityMoving = false,
  SoundPlayer soundPlayer = const SilentSoundPlayer(),
  ImageSharer? imageSharer,
}) async {
  tester.view.physicalSize = viewSize;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = buildAppRouter(includeDebugRoutes: includeDebugRoutes);
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        routerProvider.overrideWithValue(router),
        assetBundleProvider.overrideWithValue(PlatformAssetBundle()),
        keyValueStoreProvider.overrideWithValue(store),
        seedSourceProvider.overrideWithValue(() => testRunSeed),
        soundPlayerProvider.overrideWithValue(soundPlayer),
        todaySourceProvider.overrideWithValue(() => testToday),
        if (imageSharer != null) imageSharerProvider.overrideWithValue(imageSharer),
        if (!isCityMoving) isCityMovingProvider.overrideWithValue(false),
      ],
      child: const SampaiGajianApp(),
    ),
  );
  if (isCityMoving) {
    await _pumpUntilMenuIsBuilt(tester);
  } else {
    await tester.pumpAndSettle();
  }
  return router;
}

Future<void> _pumpUntilMenuIsBuilt(WidgetTester tester) async {
  const frameCount = 30;
  const frame = Duration(milliseconds: 50);
  for (var index = 0; index < frameCount; index++) {
    await tester.pump(frame);
  }
}
