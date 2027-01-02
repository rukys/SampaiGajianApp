import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sampai_gajian/app/assets/svg_assets.dart';
import 'package:sampai_gajian/app/formatting/rupiah_format.dart';
import 'package:sampai_gajian/app/theme/game_motion.dart';
import 'package:sampai_gajian/app/widgets/game_svg.dart';
import 'package:sampai_gajian/core/content/content_ids.dart';
import 'package:sampai_gajian/core/content/ending_type.dart';
import 'package:sampai_gajian/core/save/json_document_store.dart';
import 'package:sampai_gajian/core/session/player_progress.dart';
import 'package:sampai_gajian/core/session/session_providers.dart';
import 'package:sampai_gajian/features/day/phone/savings_piggy.dart';
import 'package:sampai_gajian/features/level_select/breaking_lock.dart';
import 'package:sampai_gajian/features/level_select/map_stop.dart';
import 'package:sampai_gajian/features/night_summary/night_summary_view.dart';
import 'package:sampai_gajian/features/night_summary/receipt_timeline.dart';

import '../../tool/src/content_check.dart';
import '../app/test_app.dart';
import '../app/widgets/component_harness.dart';
import '../core/memory_key_value_store.dart';
import '../tool/directory_bundle.dart';
import 'play_flow_steps.dart';

const _levelOne = LevelId('level_1');
const _levelTwo = LevelId('level_2');
const _phoneSize = Size(393, 830);
const _frame = Duration(milliseconds: 40);

final _levelOneFinished = const PlayerProgress().withRunEnded(
  levelId: _levelOne,
  ending: EndingType.secure,
  stars: 3,
  reachedFinalDay: true,
);

Future<MemoryKeyValueStore> _storeWith(PlayerProgress progress) async {
  final store = MemoryKeyValueStore();
  await JsonDocumentStore<PlayerProgress>(
    store: store,
    key: progressKey,
    schemaVersion: currentProgressSchemaVersion,
    fromJson: PlayerProgress.fromJson,
    toJson: (progress) => progress.toJson(),
  ).save(progress);
  return store;
}

Finder _coins() {
  return find.descendant(
    of: find.byType(SavingsPiggy),
    matching: find.byWidgetPredicate(
      (widget) => widget is GameSvg && widget.assetPath == SvgAssets.money,
    ),
  );
}

void main() {
  group('night receipt', () {
    test('a long day never prints longer than a short limit', () {
      final longest =
          GameMotion.receiptDelay +
          GameMotion.receiptLinesLongest +
          GameMotion.moneyCount +
          GameMotion.receiptLine;
      for (final lineCount in [0, 1, 5, 12, 40]) {
        expect(ReceiptTimeline(lineCount: lineCount).total, lessThanOrEqualTo(longest));
      }
    });

    test('lines print in order, then the money counts, then the bills', () {
      const timeline = ReceiptTimeline(lineCount: 3);
      const early = 0.25;
      expect(timeline.lineShareAt(early, 0), greaterThan(timeline.lineShareAt(early, 1)));
      expect(timeline.countShareAt(early), 0);
      expect(timeline.billsShareAt(0.7), 0);
      expect(timeline.billsShareAt(1), 1);
    });

    testWidgets('a tap finishes the receipt and shows the exact money left', (tester) async {
      await pumpTestApp(tester, store: MemoryKeyValueStore());
      await startLevelOne(tester);
      await playUntil(tester, find.byType(NightSummaryView));
      final summary = find.byType(NightSummaryView);
      final view = tester.widget<NightSummaryView>(summary);

      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(componentApp(view));
      await tester.pump(_frame);
      final sizeAtStart = tester.getSize(summary);
      final moneyLeft = find.text(formatRupiah(view.run.state.stats.moneyRupiah));
      expect(moneyLeft, findsNothing);
      await tester.tap(find.text('Ringkasan hari 1'));
      await tester.pump();
      await tester.pump(GameMotion.revealSkip);
      await tester.pump(const Duration(milliseconds: 1));
      expect(tester.hasRunningAnimations, isFalse);
      expect(moneyLeft, findsOneWidget);
      expect(tester.getSize(summary), sizeAtStart);
    });
  });

  group('piggy bank', () {
    Future<void> pumpPiggy(WidgetTester tester, int savedRupiah) {
      return tester.pumpWidget(componentApp(SavingsPiggy(savedRupiah: savedRupiah)));
    }

    testWidgets('coins drop in only when savings grow', (tester) async {
      await pumpPiggy(tester, 50000);
      expect(_coins(), findsNothing);

      await pumpPiggy(tester, 100000);
      await tester.pump(_frame);
      await tester.pump(_frame);
      expect(_coins(), findsWidgets);
      await tester.pumpAndSettle();
      expect(_coins(), findsNothing);

      await pumpPiggy(tester, 0);
      await tester.pump(_frame);
      await tester.pump(_frame);
      expect(_coins(), findsNothing);
    });
  });

  group('newly unlocked level', () {
    final content = bundleFromDirectory(defaultContentRootPath);

    List<bool> newlyUnlocked(PlayerProgress progress) {
      return [
        for (final stop in mapStopsFor(content, progress, unlockAllLevels: false))
          stop.isNewlyUnlocked,
      ];
    }

    test('is new only until it was celebrated or played', () {
      expect(newlyUnlocked(const PlayerProgress()), [false, false, false]);
      expect(newlyUnlocked(_levelOneFinished), [false, true, false]);
      expect(newlyUnlocked(_levelOneFinished.withUnlockSeen(_levelTwo)), [false, false, false]);
      expect(newlyUnlocked(_levelOneFinished.withLevelStarted(_levelTwo)), [false, false, false]);
    });

    testWidgets('its lock breaks once on the map and never again', (tester) async {
      final store = await _storeWith(_levelOneFinished);
      await pumpTestApp(tester, store: store, viewSize: _phoneSize);
      await tester.tap(find.bySemanticsLabel('Main'));
      var hasBroken = false;
      for (var index = 0; index < 100; index++) {
        await tester.pump(_frame);
        hasBroken = hasBroken || find.byType(BreakingLock).evaluate().isNotEmpty;
      }
      await tester.pumpAndSettle();
      expect(hasBroken, isTrue);
      expect(find.byType(BreakingLock), findsNothing);
      expect(store.values[progressKey], contains('"seen_unlock_level_ids":["level_2"]'));

      await tester.tap(find.bySemanticsLabel('Kembali ke menu'));
      await tester.pumpAndSettle();
      await tester.tap(find.bySemanticsLabel('Main'));
      for (var index = 0; index < 60; index++) {
        await tester.pump(_frame);
        expect(find.byType(BreakingLock), findsNothing);
      }
      await tester.pumpAndSettle();
    });
  });
}
