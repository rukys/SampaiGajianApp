import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sampai_gajian/app/route_paths.dart';
import 'package:sampai_gajian/core/session/session_providers.dart';
import 'package:sampai_gajian/features/day/stat_panel.dart';

import '../app/game_fonts.dart';
import '../app/test_app.dart';
import '../core/memory_key_value_store.dart';

const _phoneSize = Size(393, 830);
const _keyboardHeight = 320.0;

Future<void> _openLevelOneSheet(WidgetTester tester) async {
  await tester.tap(find.bySemanticsLabel('Main'));
  await tester.pumpAndSettle();
  await tester.tap(find.bySemanticsLabel('Level 1, Gang Melati, terbuka'));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(loadGameFonts);

  testWidgets('a name typed on the level sheet is used in the run and saved', (tester) async {
    final store = MemoryKeyValueStore();
    await pumpTestApp(tester, store: store);
    await _openLevelOneSheet(tester);
    expect(find.widgetWithText(TextField, 'Dimas'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Raka😀');
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Main sebagai Raka'));
    await tester.pumpAndSettle();

    expect(tester.widget<StatPanel>(find.byType(StatPanel)).characterName, 'Raka');
    expect(find.text('Raka'), findsOneWidget);
    expect(store.values[progressKey], contains('Raka'));
  });

  testWidgets('an empty name falls back to the original character', (tester) async {
    await pumpTestApp(tester, store: MemoryKeyValueStore());
    await _openLevelOneSheet(tester);
    await tester.enterText(find.byType(TextField), '  ');
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Main sebagai Dimas'));
    await tester.pumpAndSettle();
    expect(tester.widget<StatPanel>(find.byType(StatPanel)).characterName, 'Dimas');
  });

  testWidgets('the name field stays above the keyboard', (tester) async {
    await pumpTestApp(tester, store: MemoryKeyValueStore(), viewSize: _phoneSize);
    await _openLevelOneSheet(tester);
    await tester.tap(find.byType(TextField));
    tester.view.viewInsets = const FakeViewPadding(bottom: _keyboardHeight);
    await tester.pumpAndSettle();
    expect(
      tester.getRect(find.byType(TextField)).bottom,
      lessThanOrEqualTo(_phoneSize.height - _keyboardHeight),
    );
  });

  testWidgets('settings rename only characters of open levels', (tester) async {
    final store = MemoryKeyValueStore();
    final router = await pumpTestApp(tester, store: store);
    router.go(RoutePaths.settings);
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel(RegExp('^Ganti nama .*, Level ')), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Ganti nama Dimas, Level 1'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Batal Dulu');
    await tester.tap(find.bySemanticsLabel('Batal'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Ganti nama Dimas, Level 1'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Ganti nama Dimas, Level 1'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Raka');
    await tester.tap(find.bySemanticsLabel('Simpan nama'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Ganti nama Raka, Level 1'), findsOneWidget);
    expect(store.values[progressKey], contains('Raka'));
  });
}
