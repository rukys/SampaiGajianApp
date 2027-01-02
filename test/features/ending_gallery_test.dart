import 'package:flutter_test/flutter_test.dart';
import 'package:sampai_gajian/app/route_paths.dart';
import 'package:sampai_gajian/core/session/session_providers.dart';
import 'package:sampai_gajian/features/gallery/ending_tile.dart';
import 'package:sampai_gajian/features/level_select/level_select_screen.dart';

import '../app/test_app.dart';
import '../core/memory_key_value_store.dart';

const _endingCount = 5;

MemoryKeyValueStore _storeWithSeenEndings(String endingsJson) {
  return MemoryKeyValueStore()
    ..values[progressKey] = '{"schemaVersion":1,"data":{"seen_endings":$endingsJson}}';
}

void main() {
  testWidgets('an empty gallery shows every hint and a way to play', (tester) async {
    final router = await pumpTestApp(tester, store: MemoryKeyValueStore());
    router.go(RoutePaths.endingGallery);
    await tester.pumpAndSettle();

    expect(find.byType(UnseenEndingTile), findsNWidgets(_endingCount));
    expect(find.textContaining('Belum ada ending.'), findsOneWidget);
    expect(find.bySemanticsLabel('0 dari 5 ending sudah didapat'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Main'));
    await tester.pumpAndSettle();
    expect(find.byType(LevelSelectScreen), findsOneWidget);
  });

  testWidgets('a seen ending opens its story, the others stay secret', (tester) async {
    await pumpTestApp(tester, store: _storeWithSeenEndings('["getting_by"]'));
    await tester.tap(find.bySemanticsLabel('Galeri'));
    await tester.pumpAndSettle();

    expect(find.byType(SeenEndingTile), findsOneWidget);
    expect(find.byType(UnseenEndingTile), findsNWidgets(_endingCount - 1));
    expect(find.text('Terjerat Utang'), findsNothing);
    expect(find.textContaining('Belum ada ending.'), findsNothing);

    await tester.tap(find.bySemanticsLabel('Pas-pasan, sudah didapat. Buka untuk membaca lagi.'));
    await tester.pumpAndSettle();
    expect(find.textContaining('sisa yang tipis'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Tutup').last);
    await tester.pumpAndSettle();
    expect(find.textContaining('sisa yang tipis'), findsNothing);
  });
}
