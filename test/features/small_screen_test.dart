import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sampai_gajian/app/route_paths.dart';

import '../app/test_app.dart';
import '../core/memory_key_value_store.dart';

const _smallPhone = Size(360, 12000);
const _largestTextScale = 2.0;

void main() {
  group('a 360 dp screen with text at 200%', () {
    setUp(() {
      TestWidgetsFlutterBinding.ensureInitialized().platformDispatcher.textScaleFactorTestValue =
          _largestTextScale;
    });

    tearDown(() {
      TestWidgetsFlutterBinding.instance.platformDispatcher.clearTextScaleFactorTestValue();
    });

    testWidgets('the asset gallery lays out without overflow', (tester) async {
      final router = await pumpTestApp(tester, store: MemoryKeyValueStore(), viewSize: _smallPhone);

      router.go(RoutePaths.assetGallery);
      await tester.pumpAndSettle();

      expect(find.text('Galeri aset'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('the menu and level select lay out without overflow', (tester) async {
      final router = await pumpTestApp(tester, store: MemoryKeyValueStore(), viewSize: _smallPhone);
      expect(tester.takeException(), isNull);

      router.go(RoutePaths.levelSelect);
      await tester.pumpAndSettle();

      expect(find.text('Dimas'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
