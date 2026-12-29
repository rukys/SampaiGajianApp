import 'package:flutter_test/flutter_test.dart';
import 'package:sampai_gajian/app/widgets/chunky_button.dart';
import 'package:sampai_gajian/features/day/day_view.dart';
import 'package:sampai_gajian/features/event_card/event_card_view.dart';

import '../../tool/src/simulation_strategy.dart';

const maxPlayTaps = 1200;

Future<void> startLevelOne(WidgetTester tester) async {
  await tester.tap(find.bySemanticsLabel('Main'));
  await tester.pumpAndSettle();
  await tester.tap(find.bySemanticsLabel('Level 1, Gang Melati, terbuka'));
  await tester.pumpAndSettle();
  await tester.tap(find.bySemanticsLabel('Main sebagai Dimas'));
  await tester.pumpAndSettle();
}

Future<void> takeOneStep(WidgetTester tester) async {
  final eventCards = find.byType(EventCardView);
  if (eventCards.evaluate().isNotEmpty) {
    final run = tester.widget<DayView>(find.byType(DayView)).run;
    final card = tester.widget<EventCardView>(eventCards).card;
    final choiceButtons = find.descendant(of: eventCards, matching: find.byType(ChunkyButton));
    final preferredButton = choiceButtons.at(SimulationStrategy.balanced.policy(run.state, card));
    final isPreferredEnabled = tester.widget<ChunkyButton>(preferredButton).onPressed != null;
    await tester.tap(
      isPreferredEnabled
          ? preferredButton
          : find
                .descendant(
                  of: eventCards,
                  matching: find.byWidgetPredicate(
                    (widget) => widget is ChunkyButton && widget.onPressed != null,
                  ),
                )
                .first,
    );
  } else {
    await tester.tap(
      find.byWidgetPredicate(
        (widget) => widget is ChunkyButton && widget.variant == ChunkyButtonVariant.primary,
      ),
    );
  }
  await tester.pumpAndSettle();
}

Future<void> playUntil(WidgetTester tester, Finder target) async {
  for (var tap = 0; tap < maxPlayTaps && target.evaluate().isEmpty; tap++) {
    await takeOneStep(tester);
  }
}
