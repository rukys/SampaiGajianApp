import 'package:flutter_test/flutter_test.dart';
import 'package:sampai_gajian/app/route_paths.dart';
import 'package:sampai_gajian/core/save/save_repository.dart';
import 'package:sampai_gajian/core/session/session_providers.dart';
import 'package:sampai_gajian/core/settings/settings_providers.dart';

import '../app/test_app.dart';
import '../core/memory_key_value_store.dart';
import 'play_flow_steps.dart';

void main() {
  testWidgets('choosing a text size is saved', (tester) async {
    final store = MemoryKeyValueStore();
    final router = await pumpTestApp(tester, store: store);

    router.go(RoutePaths.settings);
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Besar'));
    await tester.pumpAndSettle();

    expect(store.values[settingsKey], contains('large'));
  });

  testWidgets('resetting progress asks first, then clears stars and the run', (tester) async {
    final store = MemoryKeyValueStore();
    final router = await pumpTestApp(tester, store: store);
    await startLevelOne(tester);
    expect(store.values[runSaveKey], isNotNull);
    await tester.tap(find.bySemanticsLabel('Kembali ke menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Keluar ke menu'));
    await tester.pumpAndSettle();

    router.go(RoutePaths.settings);
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Reset progres').last);
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Batal'));
    await tester.pumpAndSettle();
    expect(store.values[progressKey], isNotNull);

    await tester.tap(find.bySemanticsLabel('Reset progres').last);
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Hapus progres'));
    await tester.pumpAndSettle();

    expect(store.values.containsKey(progressKey), isFalse);
    expect(store.values.containsKey(runSaveKey), isFalse);
    expect(find.text('Progres sudah dihapus.'), findsOneWidget);
  });
}
