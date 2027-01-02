import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sampai_gajian/app/route_paths.dart';
import 'package:sampai_gajian/features/help/help_screen.dart';

import '../app/test_app.dart';
import '../core/memory_key_value_store.dart';
import 'play_flow_steps.dart';

const _smallPhone = Size(360, 12000);
const _shortPhone = Size(360, 640);
const _largestTextScale = 2.0;

const _titlesByPath = {
  RoutePaths.assetGallery: 'Galeri aset',
  RoutePaths.levelSelect: 'Kota Sentosa',
  RoutePaths.endingGallery: 'Galeri ending',
  RoutePaths.dailyChallenge: 'Tantangan harian',
  RoutePaths.sources: 'Sumber data',
  RoutePaths.help: 'Butuh bantuan?',
  RoutePaths.settings: 'Pengaturan',
  RoutePaths.about: 'Tentang',
};

void main() {
  group('a 360 dp screen with text at 200%', () {
    setUp(() {
      TestWidgetsFlutterBinding.ensureInitialized().platformDispatcher.textScaleFactorTestValue =
          _largestTextScale;
    });

    tearDown(() {
      TestWidgetsFlutterBinding.instance.platformDispatcher.clearTextScaleFactorTestValue();
    });

    testWidgets('the menu lays out without overflow', (tester) async {
      await pumpTestApp(tester, store: MemoryKeyValueStore(), viewSize: _smallPhone);

      expect(find.bySemanticsLabel('Main'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('every menu button can be reached on a short phone with a saved run', (
      tester,
    ) async {
      final store = MemoryKeyValueStore();
      await pumpTestApp(tester, store: store, viewSize: _smallPhone);
      await startLevelOne(tester);
      await tester.pumpWidget(const SizedBox());
      await pumpTestApp(tester, store: store, viewSize: _shortPhone);

      await tester.scrollUntilVisible(find.text('Butuh bantuan?'), _shortPhone.height / 2);
      expect(find.bySemanticsLabel('Lanjutkan'), findsOneWidget);
      await tester.ensureVisible(find.bySemanticsLabel('Butuh bantuan?'));
      await tester.pumpAndSettle();
      await tester.tap(find.bySemanticsLabel('Butuh bantuan?'));
      await tester.pumpAndSettle();
      expect(find.byType(HelpScreen), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    for (final MapEntry(key: path, value: title) in _titlesByPath.entries) {
      testWidgets('$title lays out without overflow', (tester) async {
        final router = await pumpTestApp(
          tester,
          store: MemoryKeyValueStore(),
          viewSize: _smallPhone,
        );

        router.go(path);
        await tester.pumpAndSettle();

        expect(find.bySemanticsLabel(title), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('a whole run lays out without overflow', (tester) async {
      await pumpTestApp(tester, store: MemoryKeyValueStore(), viewSize: _smallPhone);

      await startLevelOne(tester);
      expect(tester.takeException(), isNull);
      await playUntil(tester, find.bySemanticsLabel('Tidur'));
      expect(tester.takeException(), isNull);
      await playUntil(tester, find.bySemanticsLabel('Lihat rapor'));
      expect(tester.takeException(), isNull);

      await tester.tap(find.bySemanticsLabel('Lihat rapor'));
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel('Rapor'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
