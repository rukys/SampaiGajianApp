import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sampai_gajian/app/widgets/character_avatar.dart';
import 'package:sampai_gajian/app/widgets/chunky_button.dart';
import 'package:sampai_gajian/core/save/save_repository.dart';
import 'package:sampai_gajian/core/session/session_providers.dart';
import 'package:sampai_gajian/features/day/day_view.dart';
import 'package:sampai_gajian/features/day/phone/chat_app.dart';
import 'package:sampai_gajian/features/day/phone/notifications_app.dart';
import 'package:sampai_gajian/features/day/phone/plan_app.dart';
import 'package:sampai_gajian/features/event_card/event_card_view.dart';
import 'package:sampai_gajian/features/ending/coin_rain.dart';

import '../app/test_app.dart';
import '../core/memory_key_value_store.dart';
import 'play_flow_steps.dart';

int _logLength(WidgetTester tester) {
  return tester.widget<DayView>(find.byType(DayView)).run.logEntries.length;
}

void main() {
  testWidgets('a new run starts on day 1 in the morning', (tester) async {
    final store = MemoryKeyValueStore();
    await pumpTestApp(tester, store: store);

    await startLevelOne(tester);

    expect(find.bySemanticsLabel('Hari 1/30 · Pagi'), findsOneWidget);
    expect(find.byType(EventCardView), findsOneWidget);
    expect(store.values[runSaveKey], isNotNull);
    expect(store.values[progressKey], contains('level_1'));
  });

  testWidgets('a whole run reaches an ending, records stars and shows the report', (tester) async {
    final store = MemoryKeyValueStore();
    await pumpTestApp(tester, store: store);
    await startLevelOne(tester);

    await playUntil(tester, find.bySemanticsLabel('Lihat rapor'));
    expect(find.bySemanticsLabel('Lihat rapor'), findsOneWidget);
    final progress = jsonDecode(store.values[progressKey] ?? '{}') as Map<String, Object?>;
    final progressData = progress['data'] as Map<String, Object?>?;
    expect(progressData?['finished_level_ids'], ['level_1']);

    await tester.tap(find.bySemanticsLabel('Lihat rapor'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Rapor'), findsOneWidget);
    expect(find.text('Pengeluaran per kategori'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Kembali'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Lihat rapor'), findsOneWidget);
    expect(find.byType(CoinRain), findsNothing);
    await tester.tap(find.bySemanticsLabel('Lihat rapor'));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Kembali ke peta'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Level 2, Kawasan Industri Sentosa, terbuka'), findsOneWidget);
    expect(find.byType(CharacterAvatar), findsOneWidget);
  });

  testWidgets('a quick second tap does not answer the next card', (tester) async {
    await pumpTestApp(tester, store: MemoryKeyValueStore());
    await startLevelOne(tester);
    final choice = find
        .descendant(of: find.byType(EventCardView), matching: find.byType(ChunkyButton))
        .first;
    final position = tester.getCenter(choice);

    await tester.tapAt(position);
    await tester.pump();
    final entriesAfterFirstTap = _logLength(tester);
    await tester.tapAt(position);
    await tester.pump();

    expect(_logLength(tester), entriesAfterFirstTap);
    await tester.pumpAndSettle();
  });

  testWidgets('the night summary shows the money left before sleeping', (tester) async {
    await pumpTestApp(tester, store: MemoryKeyValueStore());
    await startLevelOne(tester);

    await playUntil(tester, find.bySemanticsLabel('Tidur'));

    expect(find.text('Ringkasan hari 1'), findsOneWidget);
    expect(find.text('Gaji masuk'), findsWidgets);
    expect(find.text('Sisa uang'), findsOneWidget);
  });

  testWidgets('the phone switches between its five apps', (tester) async {
    await pumpTestApp(tester, store: MemoryKeyValueStore());
    await startLevelOne(tester);
    await playUntil(tester, find.bySemanticsLabel('Tidur'));

    expect(find.byType(PlanApp), findsOneWidget);
    await tester.tap(find.bySemanticsLabel(RegExp('^Dompet')));
    await tester.pumpAndSettle();
    expect(find.text('Saldo'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel(RegExp('^Kalender')));
    await tester.pumpAndSettle();
    expect(find.text('Hari 1 dari 30'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel(RegExp('^Notifikasi')));
    await tester.pumpAndSettle();
    expect(find.byType(NotificationsApp), findsOneWidget);
    await tester.tap(find.bySemanticsLabel(RegExp('^Chat')));
    await tester.pumpAndSettle();
    expect(find.byType(ChatApp), findsOneWidget);
    expect(find.text('Saldo'), findsNothing);
  });

  testWidgets('a run saved at the end of a day continues after a restart', (tester) async {
    final store = MemoryKeyValueStore();
    await pumpTestApp(tester, store: store);
    await startLevelOne(tester);
    await playUntil(tester, find.bySemanticsLabel(RegExp('^Hari 2/30')));
    final savedAfterFirstDay = store.values[runSaveKey];

    await tester.pumpWidget(const SizedBox());
    await pumpTestApp(tester, store: store);
    expect(find.bySemanticsLabel('Lanjutkan'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Lanjutkan'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Hari 2/30 · Pagi'), findsOneWidget);
    expect(store.values[runSaveKey], savedAfterFirstDay);
  });

  testWidgets('leaving a run asks first', (tester) async {
    await pumpTestApp(tester, store: MemoryKeyValueStore());
    await startLevelOne(tester);

    await tester.tap(find.bySemanticsLabel('Kembali ke menu'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Keluar ke menu?'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Tetap main'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Hari 1/30 · Pagi'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Kembali ke menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Keluar ke menu'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Lanjutkan'), findsOneWidget);
  });

  testWidgets('a corrupted save is reported on the menu', (tester) async {
    final store = MemoryKeyValueStore()..values[runSaveKey] = 'not json';
    await pumpTestApp(tester, store: store);

    expect(find.textContaining('tidak bisa dilanjutkan'), findsOneWidget);
    expect(find.bySemanticsLabel('Lanjutkan'), findsNothing);

    await tester.tap(find.bySemanticsLabel('Mulai ronde baru'));
    await tester.pumpAndSettle();
    expect(find.textContaining('tidak bisa dilanjutkan'), findsNothing);
  });
}
