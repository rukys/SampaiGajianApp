import 'package:sampai_gajian/core/content/content_ids.dart';
import 'package:sampai_gajian/core/content/day_phase.dart';
import 'package:sampai_gajian/core/content/event_conditions.dart';
import 'package:sampai_gajian/core/engine/card_eligibility.dart';
import 'package:sampai_gajian/core/engine/player_stats.dart';
import 'package:test/test.dart';

import '../test_content.dart';

void main() {
  final level = testLevel();

  test('a plain card in the current phase is drawable', () {
    expect(isCardDrawable(testCard('lunch'), testState(), level), isTrue);
  });

  test('a card from another phase is not drawable', () {
    final card = testCard('breakfast', phase: DayPhase.morning);
    expect(isCardDrawable(card, testState(), level), isFalse);
  });

  test('a card for another level is not drawable', () {
    final card = testCard('office', levels: const [2]);
    expect(isCardDrawable(card, testState(), level), isFalse);
  });

  test('a follow-up-only card is never drawn at random', () {
    final card = testCard('debt_collector', followUpOnly: true);
    expect(isCardDrawable(card, testState(), level), isFalse);
  });

  test('a card already drawn today is not drawn again', () {
    final state = testState().copyWith(drawnTodayEventIds: const [EventId('lunch')]);
    expect(isCardDrawable(testCard('lunch'), state, level), isFalse);
  });

  test('day range limits the card', () {
    final card = testCard('late_month', conditions: const EventConditions(minDay: 3, maxDay: 4));
    expect(isCardDrawable(card, testState(dayNumber: 2), level), isFalse);
    expect(isCardDrawable(card, testState(dayNumber: 3), level), isTrue);
    expect(isCardDrawable(card, testState(dayNumber: 5), level), isFalse);
  });

  test('required and excluded flags are respected', () {
    final card = testCard(
      'gossip',
      conditions: const EventConditions(requiresFlags: ['met_friend'], excludesFlags: ['moved']),
    );
    expect(isCardDrawable(card, testState(), level), isFalse);
    expect(isCardDrawable(card, testState(flags: const ['met_friend']), level), isTrue);
    expect(isCardDrawable(card, testState(flags: const ['met_friend', 'moved']), level), isFalse);
  });

  test('stat ranges are respected', () {
    final card = testCard(
      'broke',
      conditions: const EventConditions(maxMoneyRupiah: 100000, minMood: 20),
    );
    const richStats = PlayerStats(moneyRupiah: 500000, energy: 50, mood: 50, relationships: 50);
    const brokeStats = PlayerStats(moneyRupiah: 50000, energy: 50, mood: 50, relationships: 50);
    const sadStats = PlayerStats(moneyRupiah: 50000, energy: 50, mood: 10, relationships: 50);
    expect(isCardDrawable(card, testState(stats: richStats), level), isFalse);
    expect(isCardDrawable(card, testState(stats: brokeStats), level), isTrue);
    expect(isCardDrawable(card, testState(stats: sadStats), level), isFalse);
  });

  test('a minimum credit score needs a credit score', () {
    final card = testCard('collector', conditions: const EventConditions(minCreditScore: 2));
    const noScore = PlayerStats(moneyRupiah: 0, energy: 50, mood: 50, relationships: 50);
    expect(isCardDrawable(card, testState(stats: noScore), level), isFalse);
    expect(isCardDrawable(card, testState(stats: noScore.copyWith(creditScore: 2)), level), isTrue);
  });

  test('max occurrences stops a card after it was drawn enough times', () {
    final card = testCard('bonus', conditions: const EventConditions(maxOccurrences: 1));
    final drawnOnce = testState().copyWith(occurrencesByEventId: const {'bonus': 1});
    expect(isCardDrawable(card, testState(), level), isTrue);
    expect(isCardDrawable(card, drawnOnce, level), isFalse);
  });
}
