import 'package:sampai_gajian/core/content/choice.dart';
import 'package:sampai_gajian/core/content/event_card.dart';
import 'package:sampai_gajian/core/engine/auto_play.dart';
import 'package:sampai_gajian/core/engine/game_state.dart';
import 'package:sampai_gajian/core/rng/run_rng.dart';

const _riskyChoiceScore = -1000000000;
const _scoreScale = 1000;
const _comfortableMoneyRupiah = 800000;
const _tightMoneyRupiah = 300000;
const _rupiahPerPointWhenComfortable = 10000;
const _rupiahPerPointWhenCareful = 5000;
const _rupiahPerPointWhenTight = 2500;
const _lowStatThreshold = 30;
const _highStatThreshold = 70;
const _lowStatPercent = 250;
const _normalStatPercent = 100;
const _highStatPercent = 40;
const _percentScale = 100;
const _worriedStatThreshold = 35;
const _hesitationPoints = 15;
const _curiosityPercent = 35;
const _daySpread = 1009;
const _hesitationSeedMask = 0xFFFFFFFF;
const _codeUnitSpread = 31;

enum SimulationStrategy {
  frugal('frugal'),
  thrifty('thrifty'),
  balanced('balanced'),
  casual('casual'),
  curious('curious'),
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
      SimulationStrategy.thrifty => _thriftyChoice,
      SimulationStrategy.balanced => _balancedChoice,
      SimulationStrategy.casual => _casualChoice,
      SimulationStrategy.curious => _curiousChoice,
      SimulationStrategy.spender => _spenderChoice,
      SimulationStrategy.alwaysBorrow => _alwaysBorrowChoice,
      SimulationStrategy.alwaysGamble => _alwaysGambleChoice,
      SimulationStrategy.alwaysInvest => _alwaysInvestChoice,
    };
  }
}

int _frugalChoice(GameState state, EventCard card) {
  return _bestChoiceIndex(card, (choice) {
    if (isRiskyChoice(choice)) {
      return _riskyChoiceScore;
    }
    return choice.effects.moneyRupiah;
  });
}

int _thriftyChoice(GameState state, EventCard card) {
  final stats = state.stats;
  final isWorried = [
    stats.energy,
    stats.mood,
    stats.relationships,
  ].any((stat) => stat < _worriedStatThreshold);
  return isWorried ? _balancedChoice(state, card) : _frugalChoice(state, card);
}

int _balancedChoice(GameState state, EventCard card) {
  return _bestChoiceIndex(card, (choice) => _balancedScore(state, choice));
}

int _casualChoice(GameState state, EventCard card) {
  final hesitation = _hesitationRngFor(state, card);
  return _bestChoiceIndex(card, (choice) {
    final hesitationScore = hesitation.nextIntInRange(
      min: -_hesitationPoints * _scoreScale,
      max: _hesitationPoints * _scoreScale,
    );
    return _balancedScore(state, choice) + hesitationScore;
  });
}

int _curiousChoice(GameState state, EventCard card) {
  final riskyIndex = card.choices.indexWhere(isRiskyChoice);
  if (riskyIndex >= 0 && _hesitationRngFor(state, card).rollPercent(_curiosityPercent)) {
    return riskyIndex;
  }
  return _casualChoice(state, card);
}

RunRng _hesitationRngFor(GameState state, EventCard card) {
  final cardNumber = card.id.value.codeUnits.fold<int>(
    state.dayNumber * _daySpread,
    (total, codeUnit) => (total * _codeUnitSpread + codeUnit) & _hesitationSeedMask,
  );
  return RunRng.fromSeed(state.rngState ^ cardNumber);
}

int _balancedScore(GameState state, Choice choice) {
  if (isRiskyChoice(choice)) {
    return _riskyChoiceScore;
  }
  final effects = choice.effects;
  return effects.moneyRupiah * _scoreScale ~/ _rupiahPerPoint(state.stats.moneyRupiah) +
      _statScore(effects.energy, state.stats.energy) +
      _statScore(effects.mood, state.stats.mood) +
      _statScore(effects.relationships, state.stats.relationships);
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

int _rupiahPerPoint(int moneyRupiah) {
  if (moneyRupiah < _tightMoneyRupiah) {
    return _rupiahPerPointWhenTight;
  }
  return moneyRupiah < _comfortableMoneyRupiah
      ? _rupiahPerPointWhenCareful
      : _rupiahPerPointWhenComfortable;
}

int _statScore(int change, int currentValue) {
  final percent = switch (currentValue) {
    < _lowStatThreshold => _lowStatPercent,
    > _highStatThreshold => _highStatPercent,
    _ => _normalStatPercent,
  };
  return change * _scoreScale * percent ~/ _percentScale;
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
