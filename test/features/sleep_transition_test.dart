import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sampai_gajian/app/theme/game_motion.dart';
import 'package:sampai_gajian/features/day/day_view.dart';
import 'package:sampai_gajian/features/event_card/event_card_view.dart';
import 'package:sampai_gajian/features/sleep/night_worry.dart';
import 'package:sampai_gajian/features/sleep/sleep_overlay.dart';

import '../app/test_app.dart';
import '../app/widgets/component_harness.dart';
import '../core/memory_key_value_store.dart';
import 'play_flow_steps.dart';

const _oneFrame = Duration(milliseconds: 16);

int _dayNumber(WidgetTester tester) {
  return tester.widget<DayView>(find.byType(DayView)).run.state.dayNumber;
}

Future<void> _playUntilBedtime(WidgetTester tester) async {
  await pumpTestApp(tester, store: MemoryKeyValueStore());
  await startLevelOne(tester);
  await playUntil(tester, find.bySemanticsLabel('Tidur'));
}

Future<void> _tapSleep(WidgetTester tester) async {
  await tester.tap(find.bySemanticsLabel('Tidur'));
  await tester.pump();
}

Future<void> _waitUntilDark(WidgetTester tester) async {
  await tester.pump(GameMotion.sleepClose);
  await tester.pump(_oneFrame);
  await tester.pump(_oneFrame);
}

void main() {
  testWidgets('the day changes only after the screen is dark', (tester) async {
    await _playUntilBedtime(tester);

    await _tapSleep(tester);
    await tester.pump(GameMotion.sleepClose ~/ 2);
    expect(find.byType(SleepOverlay), findsOneWidget);
    expect(_dayNumber(tester), 1);

    await _waitUntilDark(tester);
    expect(_dayNumber(tester), 2);
    expect(find.byType(EventCardView), findsNothing);
    await tester.pumpAndSettle();
  });

  testWidgets('the first card of the morning appears after waking up', (tester) async {
    await _playUntilBedtime(tester);

    await _tapSleep(tester);
    await tester.pumpAndSettle();

    expect(find.byType(SleepOverlay), findsNothing);
    expect(find.byType(EventCardView), findsOneWidget);
    expect(find.bySemanticsLabel('Hari 2/30 · Pagi'), findsOneWidget);
  });

  testWidgets('a tap in the dark skips to the morning', (tester) async {
    await _playUntilBedtime(tester);

    await _tapSleep(tester);
    await _waitUntilDark(tester);
    await tester.tap(find.byType(SleepOverlay));
    await tester.pump();
    await tester.pump(GameMotion.sleepOpen);
    await tester.pump(_oneFrame);

    expect(find.byType(SleepOverlay), findsNothing);
    expect(_dayNumber(tester), 2);
    await tester.pumpAndSettle();
  });

  testWidgets('the enter key skips to the morning', (tester) async {
    await _playUntilBedtime(tester);

    await _tapSleep(tester);
    await _waitUntilDark(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    await tester.pump(GameMotion.sleepOpen);
    await tester.pump(_oneFrame);

    expect(find.byType(SleepOverlay), findsNothing);
    await tester.pumpAndSettle();
  });

  testWidgets('a double tap on the sleep button ends only one day', (tester) async {
    await _playUntilBedtime(tester);
    final buttonCenter = tester.getCenter(find.bySemanticsLabel('Tidur'));

    await tester.tapAt(buttonCenter);
    await tester.pump(_oneFrame);
    await tester.tapAt(buttonCenter);
    await tester.pump(GameMotion.sleepClose ~/ 2);
    expect(_dayNumber(tester), 1);

    await tester.pumpAndSettle();
    expect(_dayNumber(tester), 2);
  });

  testWidgets('reduced motion changes the day without the scene', (tester) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(
      disableAnimations: true,
    );
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await _playUntilBedtime(tester);

    await _tapSleep(tester);
    await tester.pump(_oneFrame);

    expect(find.byType(SleepOverlay), findsNothing);
    expect(_dayNumber(tester), 2);
    await tester.pumpAndSettle();
  });

  group('the sleep scene announces', () {
    Future<void> pumpOverlay(
      WidgetTester tester, {
      required int dayBeforeSleep,
      bool isPayday = false,
      bool isRestless = false,
      String? billReminder,
      double progress = 0.5,
    }) {
      return pumpComponent(
        tester,
        SizedBox(
          width: 360,
          height: 560,
          child: SleepOverlay(
            progress: AlwaysStoppedAnimation(progress),
            irisCenter: null,
            dayBeforeSleep: dayBeforeSleep,
            daysPerRun: 30,
            isPayday: isPayday,
            isRestless: isRestless,
            billReminder: billReminder,
            onSkip: () {},
          ),
        ),
      );
    }

    testWidgets('the next day and the days left until payday', (tester) async {
      await pumpOverlay(tester, dayBeforeSleep: 5);
      expect(
        find.bySemanticsLabel('Hari 6. 25 hari lagi gajian. Ketuk untuk lewati'),
        findsOneWidget,
      );
    });

    testWidgets('that payday is tomorrow on the last day', (tester) async {
      await pumpOverlay(tester, dayBeforeSleep: 29);
      expect(find.bySemanticsLabel(RegExp('Besok gajian')), findsOneWidget);
    });

    testWidgets('the bill that keeps the character awake', (tester) async {
      await pumpOverlay(
        tester,
        dayBeforeSleep: 5,
        isRestless: true,
        billReminder: 'Tagihan besok',
        progress: 0.35,
      );
      expect(find.byType(NightWorry), findsOneWidget);
      expect(find.bySemanticsLabel(RegExp('gajian. Tagihan besok. Ketuk')), findsOneWidget);
    });

    testWidgets('a restless night without a bill', (tester) async {
      await pumpOverlay(tester, dayBeforeSleep: 5, isRestless: true);
      expect(find.bySemanticsLabel(RegExp('Susah tidur')), findsOneWidget);
    });

    testWidgets('no worry on a calm night', (tester) async {
      await pumpOverlay(tester, dayBeforeSleep: 5);
      expect(find.byType(NightWorry), findsNothing);
    });

    testWidgets('payday after the last night', (tester) async {
      await pumpOverlay(tester, dayBeforeSleep: 30, isPayday: true);
      expect(find.bySemanticsLabel(RegExp('^Hari gajian. 30 hari terlewati')), findsOneWidget);
    });
  });
}
