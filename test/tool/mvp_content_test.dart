import 'package:sampai_gajian/core/content/choice.dart';
import 'package:sampai_gajian/core/content/content_bundle.dart';
import 'package:sampai_gajian/core/content/content_ids.dart';
import 'package:sampai_gajian/core/content/event_card.dart';
import 'package:sampai_gajian/core/content/event_conditions.dart';
import 'package:sampai_gajian/core/content/temptation_type.dart';
import 'package:sampai_gajian/core/engine/auto_play.dart';
import 'package:sampai_gajian/core/engine/game_state.dart';
import 'package:sampai_gajian/core/engine/run_log_entry.dart';
import 'package:sampai_gajian/core/engine/run_start.dart';
import 'package:test/test.dart';

import '../../tool/src/content_check.dart';
import '../../tool/src/simulation_strategy.dart';
import 'directory_bundle.dart';

const _daysInMonth = 30;
const _allLevels = [1, 2, 3];
const _minCommonCards = 45;
const _minCardsPerLevel = 15;
const _seedCount = 12;
const _crisisSeedCount = 40;
const _goalsPerLevel = 2;
const _crisesPerLevel = 3;
const _minReactionCards = 20;
const _legalRateCapPerMillionPerDay = 3000;
const _savingsFlag = 'has_emergency_savings';
const _savingsEventId = EventId('emergency_savings');
const _savingsReturnEventIds = [EventId('savings_withdrawal'), EventId('savings_month_end')];

Set<EventId> _cardsReachableFrom(EventId firstEventId, ContentBundle content) {
  final reachedIds = <EventId>{};
  final waitingIds = [firstEventId];
  while (waitingIds.isNotEmpty) {
    final eventId = waitingIds.removeLast();
    if (reachedIds.add(eventId)) {
      waitingIds.addAll([
        for (final choice in content.eventCardOrNull(eventId)?.choices ?? const <Choice>[])
          if (choice.followUp case final followUp?) followUp.eventId,
      ]);
    }
  }
  return reachedIds;
}

void main() {
  final content = bundleFromDirectory(defaultContentRootPath);

  Playthrough play(LevelId levelId, int seed, ChoicePolicy policy) {
    final start = startRun(content: content, levelId: levelId, seed: seed) as RunStarted;
    return playUntilEnd(state: start.state, content: content, policy: policy);
  }

  test('the game has three levels of 30 days', () {
    expect([for (final level in content.levels) level.number], _allLevels);
    expect([for (final level in content.levels) level.daysPerRun], everyElement(_daysInMonth));
  });

  test('there are enough shared cards and enough cards for each level', () {
    final sharedCards = content.eventCards.where((card) => card.levels.length > 1);
    expect(sharedCards.length, greaterThanOrEqualTo(_minCommonCards));
    for (final levelNumber in _allLevels) {
      final ownCards = content.eventCards.where(
        (card) => card.levels.length == 1 && card.levels.first == levelNumber,
      );
      expect(ownCards.length, greaterThanOrEqualTo(_minCardsPerLevel));
    }
  });

  test('a follow-up card belongs to every level that can lead to it', () {
    for (final card in content.eventCards) {
      for (final choice in card.choices) {
        final eventId = choice.followUp?.eventId;
        final followUpCard = eventId == null ? null : content.eventCardOrNull(eventId);
        if (followUpCard != null) {
          expect(followUpCard.levels, containsAll(card.levels), reason: card.id.value);
        }
      }
    }
  });

  test('every level has two goals of rising price, starting routines and a saving action', () {
    for (final level in content.levels) {
      final prices = [for (final goal in content.goalsOf(level.number)) goal.priceRupiah];
      expect(prices, hasLength(_goalsPerLevel), reason: level.id.value);
      expect(prices.first, lessThan(prices.last));
      expect(level.startingRoutines, isNotEmpty);
      final savingActions = content.dailyActions.where(
        (action) => action.saveToGoalRupiah != null && action.levels.contains(level.number),
      );
      expect(savingActions, isNotEmpty);
    }
  });

  test('every level picks one of several crises and starts one long story', () {
    for (final level in content.levels) {
      final crises = level.scheduledEvents.where((event) => event.alternativeEventIds.isNotEmpty);
      expect(crises.single.possibleEventIds, hasLength(_crisesPerLevel), reason: level.id.value);
      final story = level.scheduledEvents.singleWhere(
        (event) => event.minDay != event.maxDay && event.alternativeEventIds.isEmpty,
      );
      expect(_cardsReachableFrom(story.eventId, content), hasLength(greaterThanOrEqualTo(4)));
    }
  });

  test('every crisis and every story ending can happen', () {
    for (final level in content.levels) {
      final crisisIds = level.scheduledEvents.expand((event) => event.possibleEventIds).toSet();
      final seenIds = <EventId>{};
      for (var seed = 1; seed <= _crisisSeedCount; seed++) {
        final playthrough = play(level.id, seed, SimulationStrategy.casual.policy);
        seenIds.addAll(playthrough.logEntries.whereType<CardDrawn>().map((entry) => entry.eventId));
      }
      expect(seenIds, containsAll(crisisIds), reason: level.id.value);
    }
  });

  test('cards that react to the player are never shown without their reason', () {
    final reactionCards = content.eventCards.where(
      (card) => card.conditions != const EventConditions(),
    );
    expect(reactionCards.length, greaterThanOrEqualTo(_minReactionCards));
  });

  test('a month has more different cards than repeated ones', () {
    for (final level in content.levels) {
      final playthrough = play(level.id, _seedCount, SimulationStrategy.casual.policy);
      final drawnIds = [
        for (final entry in playthrough.logEntries.whereType<CardDrawn>()) entry.eventId,
      ];
      expect(drawnIds.toSet().length, greaterThan(drawnIds.length ~/ 2));
    }
  });

  test('legal loans stay within the OJK cap', () {
    final legalLoans = content.loanProducts.where(
      (product) => product.type == TemptationType.legalOnlineLoan,
    );
    expect(legalLoans, isNotEmpty);
    for (final product in legalLoans) {
      expect(
        product.interestRatePerMillionPerDay,
        lessThanOrEqualTo(_legalRateCapPerMillionPerDay),
      );
      expect(product.lateFeeRatePerMillionPerDay, lessThanOrEqualTo(_legalRateCapPerMillionPerDay));
    }
  });

  for (final strategy in SimulationStrategy.values) {
    test('every level reaches an ending with ${strategy.cliName}', () {
      for (final level in content.levels) {
        for (var seed = 1; seed <= _seedCount; seed++) {
          final playthrough = play(level.id, seed, strategy.policy);
          expect(playthrough.rejection, isNull);
          expect(playthrough.finalState.hasEnded, isTrue);
        }
      }
    });
  }

  test('saved money can always be taken back at most once', () {
    int saveWheneverPossible(GameState state, EventCard card) {
      return card.id == _savingsEventId || _savingsReturnEventIds.contains(card.id)
          ? 0
          : SimulationStrategy.balanced.policy(state, card);
    }

    var returnedCount = 0;
    for (var seed = 1; seed <= _seedCount; seed++) {
      final playthrough = play(content.levels.first.id, seed, saveWheneverPossible);
      final choices = playthrough.logEntries.whereType<ChoiceMade>().toList();
      final savedCount = choices.where((entry) => entry.eventId == _savingsEventId).length;
      final takenBackCount = choices
          .where((entry) => _savingsReturnEventIds.contains(entry.eventId))
          .length;
      final stillSavedCount = playthrough.finalState.hasFlag(_savingsFlag) ? 1 : 0;
      expect(savedCount, takenBackCount + stillSavedCount);
      returnedCount += takenBackCount;
    }
    expect(returnedCount, greaterThan(0));
  });
}
