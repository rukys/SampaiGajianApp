import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sampai_gajian/app/theme/game_motion.dart';
import 'package:sampai_gajian/app/widgets/drop_in.dart';
import 'package:sampai_gajian/app/widgets/ringing_icon.dart';
import 'package:sampai_gajian/app/widgets/typing_dots.dart';
import 'package:sampai_gajian/core/content/day_phase.dart';
import 'package:sampai_gajian/core/content/event_category.dart';
import 'package:sampai_gajian/core/engine/run_log_entry.dart';
import 'package:sampai_gajian/core/session/active_run.dart';
import 'package:sampai_gajian/features/day/phone/chat_app.dart';
import 'package:sampai_gajian/features/day/phone/chat_exchange.dart';
import 'package:sampai_gajian/features/day/phone/day_phone.dart';

import '../app/widgets/component_harness.dart';
import '../core/test_content.dart';

const ChatExchange _firstExchange = (
  contactName: 'Bagas',
  portrait: null,
  message: 'Nongkrong yuk',
  reply: 'Lain kali ya',
);
const ChatExchange _secondExchange = (
  contactName: 'Ibu',
  portrait: null,
  message: 'Sudah makan?',
  reply: 'Sudah, Bu',
);

typedef _ChatSetup = ({List<ChatExchange> exchanges, int seenCount, bool isCovered});

Future<ValueNotifier<_ChatSetup>> _pumpChat(
  WidgetTester tester,
  _ChatSetup initialSetup, {
  ValueChanged<int>? onSeen,
}) async {
  final setup = ValueNotifier(initialSetup);
  addTearDown(setup.dispose);
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(
    componentApp(
      ValueListenableBuilder(
        valueListenable: setup,
        builder: (context, value, child) => ChatApp(
          exchanges: value.exchanges,
          initialSeenCount: value.seenCount,
          isCovered: value.isCovered,
          onSeen: onSeen ?? (seenCount) {},
        ),
      ),
    ),
  );
  await tester.pump();
  return setup;
}

void main() {
  group('ChatApp', () {
    testWidgets('types first, then shows the message, then the reply', (tester) async {
      var seenCount = 0;
      await _pumpChat(tester, (
        exchanges: const [_firstExchange],
        seenCount: 0,
        isCovered: false,
      ), onSeen: (count) => seenCount = count);

      expect(find.byType(TypingDots), findsOneWidget);
      expect(find.bySemanticsLabel('Bagas sedang mengetik'), findsOneWidget);
      expect(find.text('Nongkrong yuk'), findsNothing);

      await tester.pump(GameMotion.chatTyping);
      expect(find.byType(TypingDots), findsNothing);
      expect(find.text('Nongkrong yuk'), findsOneWidget);
      expect(find.text('Lain kali ya'), findsNothing);

      await tester.pumpAndSettle();
      expect(find.text('Lain kali ya'), findsOneWidget);
      expect(seenCount, 1);
    });

    testWidgets('does not replay a chat that was already seen', (tester) async {
      await _pumpChat(tester, (exchanges: const [_firstExchange], seenCount: 1, isCovered: false));

      expect(find.byType(TypingDots), findsNothing);
      expect(find.text('Lain kali ya'), findsOneWidget);
    });

    testWidgets('waits until the event card is gone before typing', (tester) async {
      var hasBeenSeen = false;
      final setup = await _pumpChat(tester, (
        exchanges: const [_firstExchange, _secondExchange],
        seenCount: 1,
        isCovered: true,
      ), onSeen: (count) => hasBeenSeen = true);
      await tester.pump(GameMotion.chatTyping * 3);
      expect(find.text('Sudah makan?'), findsNothing);
      expect(hasBeenSeen, isFalse);

      setup.value = (
        exchanges: const [_firstExchange, _secondExchange],
        seenCount: 1,
        isCovered: false,
      );
      await tester.pumpAndSettle();
      expect(find.text('Sudah makan?'), findsOneWidget);
      expect(hasBeenSeen, isTrue);
    });

    testWidgets('shows everything at once with reduced motion', (tester) async {
      tester.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(
        disableAnimations: true,
      );
      addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
      await _pumpChat(tester, (exchanges: const [_firstExchange], seenCount: 0, isCovered: false));

      expect(find.text('Lain kali ya'), findsOneWidget);
    });
  });

  testWidgets('the chat icon counts unread chats until the chat is opened', (tester) async {
    final card = testCard('friend_invite').copyWith(npcId: 'friend');
    final run = ActiveRun(
      seed: 1,
      state: testState(dayNumber: 2),
      logEntries: [
        for (final dayNumber in [1, 2, 2])
          RunLogEntry.choiceMade(
            dayNumber: dayNumber,
            phase: DayPhase.events,
            eventId: card.id,
            choiceIndex: 0,
            spendingCategory: EventCategory.social,
            moneyDeltaRupiah: 0,
            energyDelta: 0,
            moodDelta: 0,
            relationshipsDelta: 0,
            gamblingAddictionDelta: 0,
          ),
      ],
    );
    await pumpComponent(
      tester,
      DayPhone(
        run: run,
        content: testBundle(cards: [card]),
        isCovered: false,
        onAction: (action) {},
      ),
    );
    expect(find.bySemanticsLabel('Chat, 2 baru'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Chat, 2 baru'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Chat'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Dompet'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Chat'), findsOneWidget);
  });

  testWidgets('a dropped item starts above its place and lands on it', (tester) async {
    await tester.pumpWidget(componentApp(const DropIn(order: 1, child: Text('Tagihan'))));
    await tester.pump();
    final startHeight = tester.getCenter(find.text('Tagihan')).dy;

    await tester.pumpAndSettle();

    expect(tester.getCenter(find.text('Tagihan')).dy, greaterThan(startHeight));
  });

  testWidgets('the bell swings once for each new ring', (tester) async {
    final ringNumber = ValueNotifier(0);
    addTearDown(ringNumber.dispose);
    await pumpComponent(
      tester,
      ValueListenableBuilder(
        valueListenable: ringNumber,
        builder: (context, value, child) =>
            RingingIcon(ringNumber: value, child: const SizedBox.square(dimension: 32)),
      ),
    );
    expect(tester.hasRunningAnimations, isFalse);

    ringNumber.value = 1;
    await tester.pump();
    expect(tester.hasRunningAnimations, isTrue);

    await tester.pump(GameMotion.bellRing + const Duration(milliseconds: 1));
    expect(tester.hasRunningAnimations, isFalse);
  });
}
