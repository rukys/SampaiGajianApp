import 'package:sampai_gajian/core/content/card_slot.dart';
import 'package:sampai_gajian/core/content/content_ids.dart';
import 'package:sampai_gajian/core/content/day_phase.dart';
import 'package:sampai_gajian/core/content/day_plan.dart';
import 'package:sampai_gajian/core/content/event_category.dart';
import 'package:sampai_gajian/core/content/phase_plan.dart';
import 'package:sampai_gajian/core/engine/card_draw.dart';
import 'package:sampai_gajian/core/engine/run_log_entry.dart';
import 'package:sampai_gajian/core/engine/scheduled_follow_up.dart';
import 'package:sampai_gajian/core/rng/run_rng.dart';
import 'package:test/test.dart';

import '../test_content.dart';

void main() {
  test('a slot with full chance draws a card of its category', () {
    final level = testLevel(
      dayPlan: const DayPlan(
        events: PhasePlan(slots: [CardSlot(category: EventCategory.transport)]),
      ),
    );
    final content = testBundle(
      level: level,
      cards: [
        testCard('lunch'),
        testCard('bus', category: EventCategory.transport),
      ],
    );
    final draw = drawCardsForCurrentPhase(
      state: testState(),
      content: content,
      level: level,
      rng: RunRng.fromSeed(7),
    );
    expect(draw.state.pendingEventIds, [const EventId('bus')]);
  });

  test('a slot with zero chance draws nothing', () {
    final level = testLevel(
      dayPlan: const DayPlan(
        events: PhasePlan(slots: [CardSlot(category: EventCategory.food, chancePercent: 0)]),
      ),
    );
    final content = testBundle(level: level, cards: [testCard('lunch')]);
    final draw = drawCardsForCurrentPhase(
      state: testState(),
      content: content,
      level: level,
      rng: RunRng.fromSeed(7),
    );
    expect(draw.state.pendingEventIds, isEmpty);
  });

  test('random draws never repeat a card within the day', () {
    final level = testLevel(
      dayPlan: const DayPlan(events: PhasePlan(minRandomCards: 3, maxRandomCards: 3)),
    );
    final content = testBundle(
      level: level,
      cards: [testCard('a'), testCard('b'), testCard('c'), testCard('d')],
    );
    final draw = drawCardsForCurrentPhase(
      state: testState(),
      content: content,
      level: level,
      rng: RunRng.fromSeed(99),
    );
    expect(draw.state.pendingEventIds, hasLength(3));
    expect(draw.state.pendingEventIds.toSet(), hasLength(3));
    expect(draw.state.drawnTodayEventIds, draw.state.pendingEventIds);
    expect(draw.logEntries.whereType<CardDrawn>(), hasLength(3));
  });

  test('draws stop when no card is left', () {
    final level = testLevel(
      dayPlan: const DayPlan(events: PhasePlan(minRandomCards: 3, maxRandomCards: 3)),
    );
    final content = testBundle(level: level, cards: [testCard('only')]);
    final draw = drawCardsForCurrentPhase(
      state: testState(),
      content: content,
      level: level,
      rng: RunRng.fromSeed(1),
    );
    expect(draw.state.pendingEventIds, [const EventId('only')]);
  });

  test('due follow-ups come before random cards and bypass conditions', () {
    final level = testLevel();
    final content = testBundle(
      level: level,
      cards: [testCard('lunch'), testCard('collector', followUpOnly: true, weight: 0)],
    );
    final state = testState(dayNumber: 3).copyWith(
      scheduledFollowUps: const [
        ScheduledFollowUp(eventId: EventId('collector'), dueDay: 3),
        ScheduledFollowUp(eventId: EventId('lunch'), dueDay: 9),
      ],
    );
    final draw = drawCardsForCurrentPhase(
      state: state,
      content: content,
      level: level,
      rng: RunRng.fromSeed(3),
    );
    expect(draw.state.pendingEventIds.first, const EventId('collector'));
    expect(draw.state.scheduledFollowUps, [
      const ScheduledFollowUp(eventId: EventId('lunch'), dueDay: 9),
    ]);
    expect(draw.state.occurrencesOf(const EventId('collector')), 1);
  });

  test('a follow-up for another phase waits for that phase', () {
    final level = testLevel(dayPlan: const DayPlan());
    final content = testBundle(
      level: level,
      cards: [testCard('reminder', phase: DayPhase.night, followUpOnly: true, weight: 0)],
    );
    final state = testState().copyWith(
      scheduledFollowUps: const [ScheduledFollowUp(eventId: EventId('reminder'), dueDay: 2)],
    );
    final draw = drawCardsForCurrentPhase(
      state: state,
      content: content,
      level: level,
      rng: RunRng.fromSeed(3),
    );
    expect(draw.state.pendingEventIds, isEmpty);
    expect(draw.state.scheduledFollowUps, hasLength(1));
  });

  test('the same rng state draws the same cards', () {
    final level = testLevel(
      dayPlan: const DayPlan(events: PhasePlan(minRandomCards: 1, maxRandomCards: 2)),
    );
    final content = testBundle(
      level: level,
      cards: [
        for (final id in ['a', 'b', 'c', 'd', 'e']) testCard(id),
      ],
    );
    List<EventId> drawWithSeed(int seed) {
      return drawCardsForCurrentPhase(
        state: testState(),
        content: content,
        level: level,
        rng: RunRng.fromSeed(seed),
      ).state.pendingEventIds;
    }

    expect(drawWithSeed(2026), drawWithSeed(2026));
  });
}
