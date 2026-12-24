import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:sampai_gajian/app/route_paths.dart';
import 'package:sampai_gajian/app/router.dart';
import 'package:sampai_gajian/app/sampai_gajian_app.dart';

const _titlesByPath = {
  RoutePaths.menu: 'Menu utama',
  RoutePaths.levelSelect: 'Pilih level',
  RoutePaths.play: 'Hari',
  RoutePaths.endingGallery: 'Galeri ending',
  RoutePaths.sources: 'Sumber data',
  RoutePaths.help: 'Butuh bantuan?',
  RoutePaths.settings: 'Pengaturan',
  RoutePaths.about: 'Tentang',
  RoutePaths.assetGallery: 'Galeri aset',
};

Future<GoRouter> _pumpApp(WidgetTester tester, {required bool includeDebugRoutes}) async {
  final router = buildAppRouter(includeDebugRoutes: includeDebugRoutes);
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [routerProvider.overrideWithValue(router)],
      child: const SampaiGajianApp(),
    ),
  );
  await tester.pumpAndSettle();
  return router;
}

void main() {
  group('app router', () {
    testWidgets('starts at the main menu', (tester) async {
      await _pumpApp(tester, includeDebugRoutes: false);

      expect(find.text('Menu utama'), findsOneWidget);
    });

    for (final MapEntry(key: path, value: title) in _titlesByPath.entries) {
      testWidgets('shows $title at $path', (tester) async {
        final router = await _pumpApp(tester, includeDebugRoutes: true);

        router.go(path);
        await tester.pumpAndSettle();

        expect(find.text(title), findsOneWidget);
      });
    }

    testWidgets('leaves out the asset gallery when debug routes are off', (tester) async {
      final router = await _pumpApp(tester, includeDebugRoutes: false);

      router.go(RoutePaths.assetGallery);
      await tester.pumpAndSettle();

      expect(find.text('Galeri aset'), findsNothing);
    });
  });
}
