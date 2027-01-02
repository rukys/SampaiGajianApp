import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show Switch;
import 'package:sampai_gajian/core/save/save_repository.dart';
import 'package:sampai_gajian/core/session/session_providers.dart';
import 'package:sampai_gajian/core/settings/settings_providers.dart';
import 'package:sampai_gajian/features/day/day_view.dart';
import 'package:sampai_gajian/features/settings/setting_switch_row.dart';

import '../app/test_app.dart';
import '../core/memory_key_value_store.dart';
import 'play_flow_steps.dart';

const _openLevelOne = 'Level 1, Gang Melati. Belum selesai dimainkan hari ini';
const _openLevelTwo = 'Level 2, Kawasan Industri Sentosa. Belum selesai dimainkan hari ini';

Map<String, Object?> _dataOf(String? document) {
  final json = jsonDecode(document ?? '{}') as Map<String, Object?>;
  return json['data'] as Map<String, Object?>? ?? json;
}

Future<void> _openChallenge(WidgetTester tester) async {
  await tester.tap(find.bySemanticsLabel('Tantangan'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('the challenge starts with the seed of today, not a random one', (tester) async {
    final store = MemoryKeyValueStore();
    await pumpTestApp(tester, store: store);
    await _openChallenge(tester);
    expect(find.text('2 Januari 2027'), findsOneWidget);
    expect(find.bySemanticsLabel(_openLevelTwo), findsNothing);

    await tester.tap(find.bySemanticsLabel(_openLevelOne));
    await tester.pumpAndSettle();

    final run = tester.widget<DayView>(find.byType(DayView)).run;
    expect(run.challengeDate, testToday);
    expect(run.seed, isNot(testRunSeed));
    expect(store.values[runSaveKey], contains('"challenge_date":{"year":2027,"month":1,"day":2}'));
  });

  testWidgets('finishing the challenge keeps the best result of the day', (tester) async {
    final store = MemoryKeyValueStore();
    await pumpTestApp(tester, store: store);
    await _openChallenge(tester);
    await tester.tap(find.bySemanticsLabel(_openLevelOne));
    await tester.pumpAndSettle();
    await playUntil(tester, find.bySemanticsLabel('Lihat rapor'));

    expect(find.text('Tantangan harian 2 Januari 2027'), findsOneWidget);
    final results = _dataOf(store.values[progressKey])['daily_challenge_results'];
    expect(results, hasLength(1));

    await tester.tap(find.bySemanticsLabel('Lihat rapor'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Kembali ke peta'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Kembali ke menu'));
    await tester.pumpAndSettle();
    await _openChallenge(tester);
    expect(
      find.bySemanticsLabel(RegExp('Level 1, Gang Melati. Terbaik hari ini: ')),
      findsOneWidget,
    );
  });

  testWidgets('a run in progress is only replaced after asking', (tester) async {
    final store = MemoryKeyValueStore();
    await pumpTestApp(tester, store: store);
    await startLevelOne(tester);
    final savedRun = store.values[runSaveKey];
    await tester.tap(find.bySemanticsLabel('Kembali ke menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Keluar ke menu'));
    await tester.pumpAndSettle();
    await _openChallenge(tester);

    await tester.tap(find.bySemanticsLabel(_openLevelOne));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Batal'));
    await tester.pumpAndSettle();
    expect(store.values[runSaveKey], savedRun);

    await tester.tap(find.bySemanticsLabel(_openLevelOne));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Mulai ronde baru').last);
    await tester.pumpAndSettle();
    expect(store.values[runSaveKey], contains('"challenge_date":{'));
  });

  testWidgets('opening every level for teachers reaches the map and the challenge', (tester) async {
    final store = MemoryKeyValueStore();
    await pumpTestApp(tester, store: store);
    await tester.tap(find.bySemanticsLabel('Pengaturan'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.widgetWithText(SettingSwitchRow, 'Buka semua level'),
        matching: find.byType(Switch),
      ),
    );
    await tester.pumpAndSettle();
    expect(store.values[settingsKey], contains('"unlock_all_levels":true'));
    await tester.tap(find.bySemanticsLabel('Kembali ke menu'));
    await tester.pumpAndSettle();

    await _openChallenge(tester);
    expect(find.bySemanticsLabel(_openLevelTwo), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Kembali ke menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Main'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Level 2, Kawasan Industri Sentosa, terbuka'), findsOneWidget);
    expect(
      _dataOf(store.values[progressKey])['seen_unlock_level_ids'] ?? const <Object?>[],
      isEmpty,
    );
  });
}
