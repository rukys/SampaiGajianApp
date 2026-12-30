import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sampai_gajian/app/theme/game_motion.dart';
import 'package:sampai_gajian/core/content/day_phase.dart';
import 'package:sampai_gajian/core/content/event_category.dart';
import 'package:sampai_gajian/core/engine/run_log_entry.dart';
import 'package:sampai_gajian/features/event_card/card_exit.dart';
import 'package:sampai_gajian/features/event_card/event_card_overlay.dart';

import '../app/widgets/component_harness.dart';
import '../core/test_content.dart';

const _overlaySize = Size(300, 400);

Widget _overlay({required String? cardText, required CardExit exit}) {
  return SizedBox.fromSize(
    size: _overlaySize,
    child: EventCardOverlay(
      exit: exit,
      effects: const SizedBox.shrink(),
      card: cardText == null ? null : Text(cardText, key: ValueKey(cardText)),
    ),
  );
}

void main() {
  group('cardExitFor', () {
    final card = testCard(
      'three_ways',
      choices: [
        testChoice(label: 'A'),
        testChoice(label: 'B'),
        testChoice(label: 'C'),
      ],
    );
    final content = testBundle(cards: [card]);

    CardExit exitAfterChoosing(int choiceIndex) {
      return cardExitFor([
        RunLogEntry.choiceMade(
          dayNumber: 1,
          phase: DayPhase.events,
          eventId: card.id,
          choiceIndex: choiceIndex,
          spendingCategory: EventCategory.food,
          moneyDeltaRupiah: 0,
          energyDelta: 0,
          moodDelta: 0,
          relationshipsDelta: 0,
          gamblingAddictionDelta: 0,
        ),
      ], content);
    }

    test('sends the first choice left, the last right and the middle up', () {
      expect(
        [for (var index = 0; index < 3; index++) exitAfterChoosing(index)],
        [CardExit.left, CardExit.up, CardExit.right],
      );
    });

    test('goes up when no choice was made', () {
      expect(cardExitFor(const [], content), CardExit.up);
    });
  });

  testWidgets('an answered card flies toward its exit while the next one rises', (tester) async {
    final shown = ValueNotifier((cardText: 'lama', exit: CardExit.up));
    addTearDown(shown.dispose);
    await pumpComponent(
      tester,
      ValueListenableBuilder(
        valueListenable: shown,
        builder: (context, value, child) => _overlay(cardText: value.cardText, exit: value.exit),
      ),
    );
    final restingPosition = tester.getCenter(find.text('lama'));

    shown.value = (cardText: 'baru', exit: CardExit.left);
    await tester.pump();
    await tester.pump(GameMotion.cardEnter ~/ 6);

    expect(tester.getCenter(find.text('lama')).dx, lessThan(restingPosition.dx));
    expect(tester.getCenter(find.text('baru')).dy, greaterThan(restingPosition.dy));
    await tester.pumpAndSettle();
    expect(find.text('lama'), findsNothing);
    expect(tester.getCenter(find.text('baru')).dy, restingPosition.dy);
  });
}
