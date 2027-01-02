import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sampai_gajian/app/assets/svg_assets.dart';
import 'package:sampai_gajian/app/widgets/chunky_button.dart';
import 'package:sampai_gajian/app/widgets/game_svg.dart';
import 'package:sampai_gajian/core/save/save_repository.dart';
import 'package:sampai_gajian/core/session/session_providers.dart';
import 'package:sampai_gajian/features/event_card/event_card_view.dart';
import 'package:sampai_gajian/features/level_select/level_select_screen.dart';

import '../app/game_fonts.dart';
import '../app/test_app.dart';
import '../core/memory_key_value_store.dart';
import 'play_flow_steps.dart';

const _phoneSize = Size(393, 830);
const _smallestTouchTarget = 48.0;
final _thumbZoneTop = _phoneSize.height / 2;

void _expectWithinThumbReach(WidgetTester tester, Finder target) {
  final rect = tester.getRect(target);
  expect(rect.center.dy, greaterThan(_thumbZoneTop));
  expect(rect.bottom, lessThanOrEqualTo(_phoneSize.height));
  expect(rect.height, greaterThanOrEqualTo(_smallestTouchTarget));
}

Finder _primaryButtons() {
  return find.byWidgetPredicate(
    (widget) => widget is ChunkyButton && widget.variant == ChunkyButtonVariant.primary,
  );
}

void main() {
  setUpAll(loadGameFonts);

  testWidgets('main actions stay within thumb reach on a phone', (tester) async {
    await pumpTestApp(tester, store: MemoryKeyValueStore(), viewSize: _phoneSize);
    _expectWithinThumbReach(tester, find.bySemanticsLabel('Main'));
    _expectWithinThumbReach(tester, find.bySemanticsLabel('Butuh bantuan?'));

    await tester.tap(find.bySemanticsLabel('Main'));
    await tester.pumpAndSettle();
    _expectWithinThumbReach(tester, find.bySemanticsLabel('Level 1, Gang Melati, terbuka'));

    await tester.tap(find.bySemanticsLabel('Level 1, Gang Melati, terbuka'));
    await tester.pumpAndSettle();
    _expectWithinThumbReach(tester, find.bySemanticsLabel('Main sebagai Dimas'));

    await tester.tap(find.bySemanticsLabel('Main sebagai Dimas'));
    await tester.pumpAndSettle();
    final choices = find.descendant(
      of: find.byType(EventCardView),
      matching: find.byType(ChunkyButton),
    );
    for (var index = 0; index < choices.evaluate().length; index++) {
      _expectWithinThumbReach(tester, choices.at(index));
    }
  });

  testWidgets('the buttons never cover the road, also when a label takes two lines', (
    tester,
  ) async {
    await pumpTestApp(tester, store: MemoryKeyValueStore(), viewSize: const Size(360, 740));

    final angkot = find.byWidgetPredicate(
      (widget) => widget is GameSvg && widget.assetPath == SvgAssets.angkotBody,
    );
    final playButton = tester.getRect(find.bySemanticsLabel('Main'));
    expect(tester.getSize(find.bySemanticsLabel('Butuh bantuan?')).height, greaterThan(56));
    expect(tester.getRect(angkot).bottom, lessThanOrEqualTo(playButton.top));
  });

  testWidgets('the menu has one primary action, and it continues a saved run', (tester) async {
    final store = MemoryKeyValueStore();
    await pumpTestApp(tester, store: store, viewSize: _phoneSize);
    expect(tester.widget<ChunkyButton>(_primaryButtons()).label, 'Main');

    await startLevelOne(tester);
    expect(store.values[runSaveKey], isNotNull);
    await tester.pumpWidget(const SizedBox());
    await pumpTestApp(tester, store: store, viewSize: _phoneSize);

    expect(tester.widget<ChunkyButton>(_primaryButtons()).label, 'Lanjutkan');
    _expectWithinThumbReach(tester, find.bySemanticsLabel('Lanjutkan'));
  });

  testWidgets('the character walks to a newly chosen level before it starts', (tester) async {
    final store = MemoryKeyValueStore()
      ..values[progressKey] =
          '{"schemaVersion":1,"data":{"best_stars_by_level_id":{"level_1":3},'
          '"finished_level_ids":["level_1"],"seen_endings":[],"last_played_level_id":"level_1"}}';
    await pumpTestApp(tester, store: store, viewSize: _phoneSize);
    await tester.tap(find.bySemanticsLabel('Main'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Level 2, Kawasan Industri Sentosa, terbuka'));
    await tester.pumpAndSettle();
    await tester.tap(_primaryButtons());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(LevelSelectScreen), findsOneWidget);
    expect(store.values[runSaveKey], isNull);

    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Hari 1/30 · Pagi'), findsOneWidget);
  });
}
