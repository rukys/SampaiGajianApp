import 'package:flutter_test/flutter_test.dart';
import 'package:sampai_gajian/app/route_paths.dart';

import '../core/memory_key_value_store.dart';
import 'test_app.dart';

const _placeholderTitlesByPath = {
  RoutePaths.endingGallery: 'Galeri ending',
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

      expect(find.text('Sampai Gajian'), findsOneWidget);
      expect(find.text('Main'), findsOneWidget);
    });

    testWidgets('shows the level select screen', (tester) async {
      final router = await pumpTestApp(tester, store: MemoryKeyValueStore());

      router.go(RoutePaths.levelSelect);
      await tester.pumpAndSettle();

      expect(find.text('Pilih level'), findsOneWidget);
      expect(find.text('Dimas'), findsOneWidget);
    });

    testWidgets('sends the play route back to the menu when there is no run', (tester) async {
      final router = await pumpTestApp(tester, store: MemoryKeyValueStore());

      router.go(RoutePaths.play);
      await tester.pumpAndSettle();

      expect(find.text('Main'), findsOneWidget);
    });

    for (final MapEntry(key: path, value: title) in _placeholderTitlesByPath.entries) {
      testWidgets('shows $title at $path', (tester) async {
        final router = await pumpTestApp(tester, store: MemoryKeyValueStore());

        router.go(path);
        await tester.pumpAndSettle();

        expect(find.text(title), findsOneWidget);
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

      expect(find.text('Galeri aset'), findsNothing);
    });
  });
}
