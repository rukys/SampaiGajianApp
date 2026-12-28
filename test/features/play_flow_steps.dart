import 'package:flutter_test/flutter_test.dart';
import 'package:sampai_gajian/app/widgets/chunky_button.dart';
import 'package:sampai_gajian/features/event_card/event_card_view.dart';

const maxPlayTaps = 400;

Future<void> startLevelOne(WidgetTester tester) async {
  await tester.tap(find.bySemanticsLabel('Main'));
  await tester.pumpAndSettle();
  await tester.tap(find.bySemanticsLabel('Level 1, Gang Melati, terbuka'));
  await tester.pumpAndSettle();
  await tester.tap(find.bySemanticsLabel('Main sebagai Dimas'));
  await tester.pumpAndSettle();
}

Future<void> takeOneStep(WidgetTester tester) async {
  final choiceButtons = find.descendant(
    of: find.byType(EventCardView),
    matching: find.byWidgetPredicate(
      (widget) => widget is ChunkyButton && widget.onPressed != null,
    ),
  );
  if (choiceButtons.evaluate().isNotEmpty) {
    await tester.tap(choiceButtons.first);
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
