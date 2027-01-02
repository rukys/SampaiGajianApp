import 'package:flutter_test/flutter_test.dart';
import 'package:sampai_gajian/app/route_paths.dart';

import '../core/memory_key_value_store.dart';
import 'test_app.dart';

const _titlesByPath = {
  RoutePaths.endingGallery: 'Galeri ending',
  RoutePaths.dailyChallenge: 'Tantangan harian',
  RoutePaths.sources: 'Sumber data',
  RoutePaths.help: 'Butuh bantuan?',
  RoutePaths.settings: 'Pengaturan',
  RoutePaths.about: 'Tentang',
  RoutePaths.assetGallery: 'Galeri aset',
};

void main() {
  group('app router', () {
    testWidgets('starts at the main menu', (tester) async {
      await pumpTestApp(tester, store: MemoryKeyValueStore(), includeDebugRoutes: false);

      expect(find.bySemanticsLabel('Sampai Gajian'), findsOneWidget);
      expect(find.bySemanticsLabel('Main'), findsOneWidget);
    });

    testWidgets('shows the city map', (tester) async {
      final router = await pumpTestApp(tester, store: MemoryKeyValueStore());

      router.go(RoutePaths.levelSelect);
      await tester.pumpAndSettle();

      expect(find.bySemanticsLabel('Kota Sentosa'), findsOneWidget);
      expect(find.bySemanticsLabel('Level 1, Gang Melati, terbuka'), findsOneWidget);
    });

    testWidgets('sends the play route back to the menu when there is no run', (tester) async {
      final router = await pumpTestApp(tester, store: MemoryKeyValueStore());

      router.go(RoutePaths.play);
      await tester.pumpAndSettle();

      expect(find.bySemanticsLabel('Main'), findsOneWidget);
    });

    testWidgets('sends the report route back to the menu when there is no ending', (tester) async {
      final router = await pumpTestApp(tester, store: MemoryKeyValueStore());

      router.go(RoutePaths.report);
      await tester.pumpAndSettle();

      expect(find.bySemanticsLabel('Main'), findsOneWidget);
    });

    for (final MapEntry(key: path, value: title) in _titlesByPath.entries) {
      testWidgets('shows $title at $path', (tester) async {
        final router = await pumpTestApp(tester, store: MemoryKeyValueStore());

        router.go(path);
        await tester.pumpAndSettle();

        expect(find.bySemanticsLabel(title), findsOneWidget);
      });
    }

    testWidgets('leaves out the asset gallery when debug routes are off', (tester) async {
      final router = await pumpTestApp(
        tester,
        store: MemoryKeyValueStore(),
        includeDebugRoutes: false,
      );

      router.go(RoutePaths.assetGallery);
      await tester.pumpAndSettle();

      expect(find.bySemanticsLabel('Galeri aset'), findsNothing);
    });
  });
}
