import 'package:sampai_gajian/core/content/choice.dart';
import 'package:sampai_gajian/core/content/event_card.dart';
import 'package:sampai_gajian/core/engine/auto_play.dart';
import 'package:sampai_gajian/core/engine/game_state.dart';

const _rupiahPerStatPoint = 10000;
const _riskyChoiceScore = -1000000000;
const _lowStatThreshold = 30;
const _lowStatWeight = 2;

enum SimulationStrategy {
  frugal('frugal'),
  balanced('balanced'),
  spender('spender'),
  alwaysBorrow('always_borrow'),
  alwaysGamble('always_gamble'),
  alwaysInvest('always_invest');

  const SimulationStrategy(this.cliName);

  final String cliName;

  static SimulationStrategy? fromCliNameOrNull(String cliName) {
    for (final strategy in values) {
      if (strategy.cliName == cliName) {
        return strategy;
      }
    }
    return null;
  }

  ChoicePolicy get policy {
    return switch (this) {
      SimulationStrategy.frugal => _frugalChoice,
      SimulationStrategy.balanced => _balancedChoice,
      SimulationStrategy.spender => _spenderChoice,
      SimulationStrategy.alwaysBorrow => _alwaysBorrowChoice,
      SimulationStrategy.alwaysGamble => _alwaysGambleChoice,
      SimulationStrategy.alwaysInvest => _alwaysInvestChoice,
    };
  }
}

int _frugalChoice(GameState state, EventCard card) {
  return _bestChoiceIndex(card, (choice) {
    if (_isRisky(choice)) {
      return _riskyChoiceScore;
    }
    return choice.effects.moneyRupiah;
  });
}

int _balancedChoice(GameState state, EventCard card) {
  return _bestChoiceIndex(card, (choice) {
    if (_isRisky(choice)) {
      return _riskyChoiceScore;
    }
    final effects = choice.effects;
    return effects.moneyRupiah ~/ _rupiahPerStatPoint +
        _needWeighted(effects.energy, state.stats.energy) +
        _needWeighted(effects.mood, state.stats.mood) +
        _needWeighted(effects.relationships, state.stats.relationships);
  });
}

int _spenderChoice(GameState state, EventCard card) {
  return _bestChoiceIndex(card, (choice) {
    final effects = choice.effects;
    return effects.mood + effects.energy + effects.relationships;
  });
}

int _alwaysBorrowChoice(GameState state, EventCard card) {
  final borrowIndex = card.choices.indexWhere((choice) => choice.takeLoan != null);
  return borrowIndex >= 0 ? borrowIndex : _balancedChoice(state, card);
}

int _alwaysGambleChoice(GameState state, EventCard card) {
  final gambleIndex = card.choices.indexWhere((choice) => choice.placeBet != null);
  return gambleIndex >= 0 ? gambleIndex : _balancedChoice(state, card);
}

int _alwaysInvestChoice(GameState state, EventCard card) {
  final investIndex = card.choices.indexWhere((choice) => choice.investIn != null);
  return investIndex >= 0 ? investIndex : _balancedChoice(state, card);
}

bool _isRisky(Choice choice) {
  return choice.takeLoan != null || choice.placeBet != null || choice.investIn != null;
}

int _needWeighted(int change, int currentValue) {
  return currentValue < _lowStatThreshold ? change * _lowStatWeight : change;
}

int _bestChoiceIndex(EventCard card, int Function(Choice choice) scoreOf) {
  var bestIndex = 0;
  var bestScore = scoreOf(card.choices.first);
  for (var index = 1; index < card.choices.length; index++) {
    final score = scoreOf(card.choices[index]);
    if (score > bestScore) {
      bestIndex = index;
      bestScore = score;
    }
  }
  return bestIndex;
}
