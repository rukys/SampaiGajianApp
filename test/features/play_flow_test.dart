import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sampai_gajian/core/save/save_repository.dart';
import 'package:sampai_gajian/features/event_card/event_card_view.dart';

import '../app/test_app.dart';
import '../core/memory_key_value_store.dart';

const _maxTaps = 400;

Future<void> _startLevelOne(WidgetTester tester) async {
  await tester.tap(find.text('Main'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Main sebagai Dimas'));
  await tester.pumpAndSettle();
}

Future<void> _takeOneStep(WidgetTester tester) async {
  final choiceButtons = find.descendant(
    of: find.byType(EventCardView),
    matching: find.byType(OutlinedButton),
  );
  if (choiceButtons.evaluate().isNotEmpty) {
    await tester.tap(choiceButtons.first);
  } else {
    await tester.tap(find.byType(FilledButton));
  }
  await tester.pumpAndSettle();
}

Future<void> _playUntilEnding(WidgetTester tester) async {
  for (var tap = 0; tap < _maxTaps && find.text('Lihat rapor').evaluate().isEmpty; tap++) {
    await _takeOneStep(tester);
  }
}

Future<void> _finishFirstDay(WidgetTester tester) async {
  for (var tap = 0; tap < _maxTaps && find.textContaining('Hari 2/7').evaluate().isEmpty; tap++) {
    await _takeOneStep(tester);
  }
}

void main() {
  testWidgets('a new run starts on day 1 in the morning', (tester) async {
    final store = MemoryKeyValueStore();
    await pumpTestApp(tester, store: store);

    await _startLevelOne(tester);

    expect(find.text('Hari 1/7 · Pagi'), findsOneWidget);
    expect(find.byType(EventCardView), findsOneWidget);
    expect(store.values[runSaveKey], isNotNull);
  });

  testWidgets('a whole run reaches an ending and shows the report', (tester) async {
    await pumpTestApp(tester, store: MemoryKeyValueStore());
    await _startLevelOne(tester);

    await _playUntilEnding(tester);
    expect(find.text('Lihat rapor'), findsOneWidget);

    await tester.tap(find.text('Lihat rapor'));
    await tester.pumpAndSettle();
    expect(find.text('Rapor'), findsOneWidget);
    expect(find.text('Pengeluaran per kategori'), findsOneWidget);
  });

  testWidgets('the night summary shows the money left before sleeping', (tester) async {
    await pumpTestApp(tester, store: MemoryKeyValueStore());
    await _startLevelOne(tester);

    for (var tap = 0; tap < _maxTaps && find.text('Tidur').evaluate().isEmpty; tap++) {
      await _takeOneStep(tester);
    }

    expect(find.text('Ringkasan hari 1'), findsOneWidget);
    expect(find.text('Gaji masuk'), findsOneWidget);
    expect(find.text('Sisa uang'), findsOneWidget);
  });

  testWidgets('a run saved at the end of a day continues after a restart', (tester) async {
    final store = MemoryKeyValueStore();
    await pumpTestApp(tester, store: store);
    await _startLevelOne(tester);
    await _finishFirstDay(tester);
    final savedAfterFirstDay = store.values[runSaveKey];

    await tester.pumpWidget(const SizedBox());
    await pumpTestApp(tester, store: store);
    expect(find.text('Lanjutkan'), findsOneWidget);

    await tester.tap(find.text('Lanjutkan'));
    await tester.pumpAndSettle();
    expect(find.text('Hari 2/7 · Pagi'), findsOneWidget);
    expect(store.values[runSaveKey], savedAfterFirstDay);
  });

  testWidgets('leaving a run asks first', (tester) async {
    await pumpTestApp(tester, store: MemoryKeyValueStore());
    await _startLevelOne(tester);

    await tester.tap(find.text('Ke menu'));
    await tester.pumpAndSettle();
    expect(find.text('Keluar ke menu?'), findsOneWidget);

    await tester.tap(find.text('Tetap main'));
    await tester.pumpAndSettle();
    expect(find.text('Hari 1/7 · Pagi'), findsOneWidget);

    await tester.tap(find.text('Ke menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Keluar ke menu'));
    await tester.pumpAndSettle();
    expect(find.text('Lanjutkan'), findsOneWidget);
  });

  testWidgets('a corrupted save is reported on the menu', (tester) async {
    final store = MemoryKeyValueStore()..values[runSaveKey] = 'not json';
    await pumpTestApp(tester, store: store);

    expect(find.textContaining('tidak bisa dilanjutkan'), findsOneWidget);
    expect(find.text('Lanjutkan'), findsNothing);
  });
}
