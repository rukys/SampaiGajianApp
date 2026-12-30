import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sampai_gajian/app/theme/game_motion.dart';
import 'package:sampai_gajian/app/widgets/chunky_button.dart';
import 'package:sampai_gajian/app/widgets/ribbon_banner.dart';
import 'package:sampai_gajian/core/content/event_card.dart';
import 'package:sampai_gajian/core/content/event_category.dart';
import 'package:sampai_gajian/features/event_card/card_reveal_timeline.dart';
import 'package:sampai_gajian/features/event_card/event_card_view.dart';
import 'package:sampai_gajian/features/event_card/typed_text.dart';

import '../app/widgets/component_harness.dart';
import '../core/test_content.dart';

const _frame = Duration(milliseconds: 20);
final _card = testCard(
  'staged',
  choices: [
    testChoice(label: 'Pertama'),
    testChoice(label: 'Kedua'),
  ],
);

Future<List<int>> _pumpCard(
  WidgetTester tester, {
  EventCard? card,
  MediaQueryData Function(MediaQueryData)? adjustMedia,
}) async {
  final chosen = <int>[];
  final shownCard = card ?? _card;
  final view = EventCardView(
    card: shownCard,
    content: testBundle(cards: [shownCard]),
    moneyRupiah: 1000000,
    onChoose: chosen.add,
  );
  await tester.pumpWidget(
    componentApp(
      Builder(
        builder: (context) {
          final media = MediaQuery.of(context);
          return MediaQuery(data: adjustMedia?.call(media) ?? media, child: view);
        },
      ),
    ),
  );
  await tester.pump();
  return chosen;
}

int _typedCount(WidgetTester tester) {
  return tester.widget<TypedText>(find.byType(TypedText)).typedCharacterCount;
}

double _opacityOf(WidgetTester tester, String label) {
  final button = find.widgetWithText(ChunkyButton, label);
  return tester
      .widget<Opacity>(find.ancestor(of: button, matching: find.byType(Opacity)).first)
      .opacity;
}

Future<void> _pumpUntil(WidgetTester tester, bool Function() isReached) async {
  const maxFrames = 200;
  for (var index = 0; index < maxFrames && !isReached(); index++) {
    await tester.pump(_frame);
  }
  expect(isReached(), isTrue);
}

void main() {
  group('CardRevealTimeline', () {
    CardRevealTimeline timelineFor(int characterCount) {
      return CardRevealTimeline(characterCount: characterCount, choiceCount: 3);
    }

    test('a long text never types longer than the limit', () {
      const longest = 1850;
      expect(timelineFor(400).total.inMilliseconds, longest);
      expect(timelineFor(5000).total, timelineFor(400).total);
      expect(timelineFor(20).total, lessThan(timelineFor(400).total));
    });

    test('the picture comes first, then the text, then each choice in order', () {
      final timeline = timelineFor(70);
      double progressAt(Duration moment) => moment.inMicroseconds / timeline.total.inMicroseconds;
      final afterPicture = progressAt(GameMotion.cardPicturePop);
      final afterText = progressAt(
        GameMotion.cardPicturePop + GameMotion.cardTypingPerCharacter * 70,
      );
      expect(timeline.pictureShareAt(afterPicture), closeTo(1, 0.001));
      expect(timeline.typedCharactersAt(afterPicture), 0);
      expect(timeline.typedCharactersAt(afterText), 70);
      expect(timeline.choiceShareAt(afterText, 0), closeTo(0, 0.001));
      final duringChoices = afterText + (1 - afterText) / 2;
      expect(
        timeline.choiceShareAt(duringChoices, 0),
        greaterThan(timeline.choiceShareAt(duringChoices, 1)),
      );
      expect([for (var index = 0; index < 3; index++) timeline.choiceShareAt(1, index)], [1, 1, 1]);
    });
  });

  testWidgets('the title is readable from the first frame, without a second ribbon', (
    tester,
  ) async {
    await _pumpCard(tester);
    expect(find.text(_card.title), findsOneWidget);
    expect(find.byType(RibbonBanner), findsNothing);
    expect(
      tester.getRect(find.text(_card.title)).bottom,
      lessThan(tester.getRect(find.byType(TypedText)).top),
    );
  });

  testWidgets('choices appear one by one after the text, without moving the card', (tester) async {
    await _pumpCard(tester);
    final sizeAtStart = tester.getSize(find.byType(EventCardView));
    expect(_typedCount(tester), 0);
    expect(_opacityOf(tester, 'Pertama'), 0);

    await _pumpUntil(tester, () => _opacityOf(tester, 'Pertama') > 0);
    expect(_typedCount(tester), _card.text.length);
    expect(_opacityOf(tester, 'Kedua'), lessThan(_opacityOf(tester, 'Pertama')));

    await tester.pumpAndSettle();
    expect(_opacityOf(tester, 'Kedua'), 1);
    expect(tester.getSize(find.byType(EventCardView)), sizeAtStart);
  });

  testWidgets('a tap on a hidden choice only finishes the reveal', (tester) async {
    final chosen = await _pumpCard(tester);
    final position = tester.getCenter(find.widgetWithText(ChunkyButton, 'Pertama'));
    await tester.tapAt(position);
    await tester.pump();
    await tester.pump(GameMotion.revealSkip);
    await tester.pump();
    expect(chosen, isEmpty);
    expect(_typedCount(tester), _card.text.length);
    expect(_opacityOf(tester, 'Kedua'), 1);

    await tester.tapAt(position);
    await tester.pumpAndSettle();
    expect(chosen, [0]);
  });

  for (final (reason, adjustMedia) in [
    ('less motion', (MediaQueryData media) => media.copyWith(disableAnimations: true)),
    ('a screen reader', (MediaQueryData media) => media.copyWith(accessibleNavigation: true)),
  ]) {
    testWidgets('the whole card is shown at once with $reason', (tester) async {
      await _pumpCard(tester, adjustMedia: adjustMedia);
      expect(_typedCount(tester), _card.text.length);
      expect(_opacityOf(tester, 'Kedua'), 1);
    });
  }

  testWidgets('an ad is never staged', (tester) async {
    await _pumpCard(tester, card: _card.copyWith(category: EventCategory.gambling));
    expect(_typedCount(tester), _card.text.length);
    expect(_opacityOf(tester, 'Kedua'), 1);
  });
}
