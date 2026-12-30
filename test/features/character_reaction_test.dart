import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sampai_gajian/core/engine/player_stats.dart';
import 'package:sampai_gajian/features/day/character_reaction.dart';
import 'package:sampai_gajian/features/day/stat_panel.dart';

import '../app/widgets/component_harness.dart';

const _before = PlayerStats(moneyRupiah: 0, energy: 60, mood: 60, relationships: 60);
const _portrait = 'characters/dimas_neutral';

typedef _PanelSetup = ({PlayerStats stats, bool isCovered, bool involvesTemptation});

Future<ValueNotifier<_PanelSetup>> _pumpPanel(WidgetTester tester) async {
  final setup = ValueNotifier<_PanelSetup>((
    stats: _before,
    isCovered: false,
    involvesTemptation: false,
  ));
  addTearDown(setup.dispose);
  await pumpComponent(
    tester,
    ValueListenableBuilder(
      valueListenable: setup,
      builder: (context, value, child) => StatPanel(
        stats: value.stats,
        characterName: 'Dimas',
        portrait: _portrait,
        isCovered: value.isCovered,
        involvesTemptation: value.involvesTemptation,
      ),
    ),
  );
  return setup;
}

void main() {
  group('reactionToChange', () {
    CharacterReaction? reactionTo(PlayerStats after, {bool involvesTemptation = false}) {
      return reactionToChange(
        before: _before,
        after: after,
        involvesTemptation: involvesTemptation,
      );
    }

    test('hops when life gets better', () {
      expect(reactionTo(_before.copyWith(mood: 70)), CharacterReaction.hop);
    });

    test('slumps when life gets worse', () {
      expect(reactionTo(_before.copyWith(energy: 40)), CharacterReaction.slump);
    });

    test('stays still for a change too small to feel', () {
      expect(reactionTo(_before.copyWith(energy: 60 + smallestFeltChange - 1)), isNull);
    });

    test('never celebrates a temptation, but still feels its harm', () {
      expect(reactionTo(_before.copyWith(mood: 90), involvesTemptation: true), isNull);
      expect(
        reactionTo(_before.copyWith(mood: 30), involvesTemptation: true),
        CharacterReaction.slump,
      );
    });
  });

  group('the character in the status panel', () {
    testWidgets('waits for the event card to leave before reacting', (tester) async {
      final setup = await _pumpPanel(tester);
      final restingTop = tester.getTopLeft(find.bySemanticsLabel('Sapa Dimas')).dy;

      setup.value = (stats: _before.copyWith(mood: 80), isCovered: true, involvesTemptation: false);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 150));
      expect(tester.getTopLeft(find.bySemanticsLabel('Sapa Dimas')).dy, restingTop);

      setup.value = (
        stats: _before.copyWith(mood: 80),
        isCovered: false,
        involvesTemptation: false,
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 150));
      expect(tester.getTopLeft(find.bySemanticsLabel('Sapa Dimas')).dy, lessThan(restingTop));

      await tester.pumpAndSettle();
      expect(tester.getTopLeft(find.bySemanticsLabel('Sapa Dimas')).dy, restingTop);
    });

    testWidgets('answers a tap and closes the answer on the next tap', (tester) async {
      await _pumpPanel(tester);
      expect(find.text('Aman. Masih bisa jalan.'), findsNothing);

      await tester.tap(find.bySemanticsLabel('Sapa Dimas'));
      await tester.pumpAndSettle();
      expect(find.text('Aman. Masih bisa jalan.'), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Sapa Dimas'));
      await tester.pumpAndSettle();
      expect(find.text('Aman. Masih bisa jalan.'), findsNothing);
    });

    testWidgets('says something else when stressed', (tester) async {
      final setup = await _pumpPanel(tester);
      setup.value = (
        stats: _before.copyWith(mood: 20),
        isCovered: false,
        involvesTemptation: false,
      );
      await tester.pumpAndSettle();

      await tester.tap(find.bySemanticsLabel('Sapa Dimas'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Kepala lagi penuh'), findsOneWidget);
    });
  });
}
