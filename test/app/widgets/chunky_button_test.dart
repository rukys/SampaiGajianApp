import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sampai_gajian/app/widgets/chunky_button.dart';

import 'component_harness.dart';

void main() {
  group('ChunkyButton', () {
    testWidgets('tapping calls onPressed', (tester) async {
      var pressCount = 0;
      await pumpComponent(
        tester,
        ChunkyButton(label: 'Tolak ajakan', onPressed: () => pressCount++),
      );

      await tester.tap(find.text('Tolak ajakan'));

      expect(pressCount, 1);
    });

    testWidgets('a primary button shows its label in capitals', (tester) async {
      await pumpComponent(
        tester,
        ChunkyButton(label: 'Main', variant: ChunkyButtonVariant.primary, onPressed: () {}),
      );

      expect(find.text('MAIN'), findsOneWidget);
      expect(find.bySemanticsLabel('Main'), findsOneWidget);
    });

    testWidgets('a disabled button says it cannot be used yet', (tester) async {
      await pumpComponent(tester, const ChunkyButton(label: 'Level 2', onPressed: null));

      expect(find.bySemanticsLabel('Level 2, belum bisa dipakai'), findsOneWidget);
    });

    testWidgets('the keyboard can press a focused button', (tester) async {
      var pressCount = 0;
      await pumpComponent(tester, ChunkyButton(label: 'Tidur', onPressed: () => pressCount++));

      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);

      expect(pressCount, 1);
    });
  });
}
