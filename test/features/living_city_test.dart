import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sampai_gajian/app/assets/svg_assets.dart';
import 'package:sampai_gajian/app/route_paths.dart';
import 'package:sampai_gajian/app/widgets/game_svg.dart';
import 'package:sampai_gajian/core/platform/sound_service.dart';
import 'package:sampai_gajian/core/settings/settings_providers.dart';
import 'package:sampai_gajian/features/level_select/level_select_screen.dart';
import 'package:sampai_gajian/features/settings/setting_switch_row.dart';

import '../app/test_app.dart';
import '../core/memory_key_value_store.dart';

const _phoneSize = Size(393, 830);
const _wideSize = Size(1280, 800);
const _oneSecond = Duration(seconds: 1);
const _halfway = Duration(milliseconds: 150);

class _RecordingSoundPlayer implements SoundPlayer {
  final played = <GameSound>[];

  @override
  void play(GameSound sound) => played.add(sound);
}

Finder _artwork(String assetPath) {
  return find.byWidgetPredicate((widget) => widget is GameSvg && widget.assetPath == assetPath);
}

void _stopMotionAfterTest(WidgetTester tester) {
  addTearDown(() => tester.binding.platformDispatcher.clearAccessibilityFeaturesTestValue());
}

void main() {
  testWidgets('the angkot and the clouds keep moving on the menu', (tester) async {
    await pumpTestApp(
      tester,
      store: MemoryKeyValueStore(),
      viewSize: _phoneSize,
      isCityMoving: true,
    );
    final angkotBefore = tester.getCenter(_artwork(SvgAssets.angkotBody));
    final cloudBefore = tester.getCenter(_artwork(SvgAssets.cloud).first);
    await tester.pump(_oneSecond);
    expect(tester.getCenter(_artwork(SvgAssets.angkotBody)).dx, greaterThan(angkotBefore.dx));
    expect(tester.getCenter(_artwork(SvgAssets.cloud).first).dx, greaterThan(cloudBefore.dx));
  });

  testWidgets('the city stands still when the device asks for less motion', (tester) async {
    _stopMotionAfterTest(tester);
    tester.binding.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    await pumpTestApp(
      tester,
      store: MemoryKeyValueStore(),
      viewSize: _phoneSize,
      isCityMoving: true,
    );
    final before = tester.getCenter(_artwork(SvgAssets.angkotBody));
    await tester.pump(_oneSecond);
    expect(tester.getCenter(_artwork(SvgAssets.angkotBody)), before);
    expect(tester.binding.hasScheduledFrame, isFalse);
  });

  testWidgets('the settings switch stops the city and is saved', (tester) async {
    final store = MemoryKeyValueStore();
    final router = await pumpTestApp(tester, store: store, isCityMoving: true);
    router.go(RoutePaths.settings);
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.widgetWithText(SettingSwitchRow, 'Kota bergerak'),
        matching: find.byType(Switch),
      ),
    );
    await tester.pumpAndSettle();
    expect(store.values[settingsKey], contains('"is_city_moving":false'));

    router.go(RoutePaths.menu);
    await tester.pumpAndSettle();
    expect(_artwork(SvgAssets.angkotBody), findsOneWidget);
  });

  testWidgets('touching the angkot honks its horn and makes it hop', (tester) async {
    final sounds = _RecordingSoundPlayer();
    await pumpTestApp(
      tester,
      store: MemoryKeyValueStore(),
      viewSize: _phoneSize,
      soundPlayer: sounds,
    );
    final angkot = _artwork(SvgAssets.angkotBody);
    final before = tester.getCenter(angkot);
    await tester.tap(angkot);
    await tester.pump();
    await tester.pump(_halfway);
    expect(sounds.played, [GameSound.horn]);
    expect(tester.getCenter(angkot).dy, lessThan(before.dy));
    await tester.pumpAndSettle();
    expect(tester.getCenter(angkot), before);
  });

  for (final (name, asset) in [
    ('water tower', SvgAssets.waterTower),
    ('meatball cart', SvgAssets.baksoCart),
  ]) {
    testWidgets('touching the $name makes it react, then rest', (tester) async {
      await pumpTestApp(tester, store: MemoryKeyValueStore(), viewSize: _phoneSize);
      await tester.tapAt(tester.getRect(_artwork(asset)).topCenter + const Offset(0, 24));
      await tester.pump();
      await tester.pump(_halfway);
      expect(tester.hasRunningAnimations, isTrue);
      await tester.pumpAndSettle();
    });
  }

  testWidgets('a wide browser fills the road with city blocks but one character', (tester) async {
    await pumpTestApp(tester, store: MemoryKeyValueStore(), viewSize: _wideSize);
    expect(_artwork(SvgAssets.waterTower), findsNWidgets(3));
    expect(_artwork(SvgAssets.dimasNeutral), findsOneWidget);
    expect(_artwork(SvgAssets.angkotBody), findsOneWidget);
  });

  testWidgets('a low and wide window shows the menu without overflow', (tester) async {
    await pumpTestApp(tester, store: MemoryKeyValueStore(), viewSize: const Size(900, 400));
    expect(tester.takeException(), isNull);
  });

  testWidgets('the main button still opens the map while the city moves', (tester) async {
    await pumpTestApp(
      tester,
      store: MemoryKeyValueStore(),
      viewSize: _phoneSize,
      isCityMoving: true,
    );
    await tester.tap(find.bySemanticsLabel('Main'));
    await tester.pumpAndSettle();
    expect(find.byType(LevelSelectScreen), findsOneWidget);
  });
}
