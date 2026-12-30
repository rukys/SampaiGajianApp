import 'package:sampai_gajian/core/content/choice.dart';
import 'package:sampai_gajian/core/content/content_bundle.dart';
import 'package:sampai_gajian/core/content/daily_action.dart';
import 'package:sampai_gajian/core/content/daily_routine.dart';
import 'package:sampai_gajian/core/content/event_card.dart';
import 'package:sampai_gajian/core/content/level_definition.dart';
import 'package:sampai_gajian/core/content/stat_effects.dart';
import 'package:sampai_gajian/core/engine/auto_play.dart';
import 'package:sampai_gajian/core/engine/daily_action_rules.dart';
import 'package:sampai_gajian/core/engine/free_action_policy.dart';
import 'package:sampai_gajian/core/engine/game_state.dart';
import 'package:sampai_gajian/core/engine/player_action.dart';
import 'package:sampai_gajian/core/engine/routine_rules.dart';
import 'package:sampai_gajian/core/rng/run_rng.dart';

const _riskyChoiceScore = -1000000000;
const _scoreScale = 1000;
const _comfortableMoneyRupiah = 800000;
const _tightMoneyRupiah = 250000;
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
const _daysPerMonth = 30;
const _daySpread = 1009;
const _hesitationSeedMask = 0xFFFFFFFF;
const _codeUnitSpread = 31;
const _routineHorizonDays = 7;
const _budgetSharePerPoint = 15;
const _minRoutineRupiahPerPoint = 1000;
const _maxRoutineRupiahPerPoint = 6000;
const _casualActionPercent = 60;
const _goalSavingScore = 12 * _scoreScale;
const _earlyRepaymentScore = 20 * _scoreScale;
const _spareDailyBudgetRupiah = 12000;
const _carefulReserveRupiah = 350000;
const _casualReserveRupiah = 60000;
const _repaymentReserveFactor = 2;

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

  FreeActionPolicy freeActionPolicy(ContentBundle content) {
    return switch (this) {
      SimulationStrategy.frugal || SimulationStrategy.spender => noFreeAction,
      SimulationStrategy.casual ||
      SimulationStrategy.curious => (state) => _casualFreeAction(state, content),
      SimulationStrategy.thrifty ||
      SimulationStrategy.balanced => (state) => _bestFreeAction(state, content),
      SimulationStrategy.alwaysBorrow ||
      SimulationStrategy.alwaysGamble ||
      SimulationStrategy.alwaysInvest => (state) => _bestFreeAction(
        state,
        content,
        reserveRupiah: _casualReserveRupiah,
      ),
    };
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

PlayerAction? _casualFreeAction(GameState state, ContentBundle content) {
  final isInterested = RunRng.fromSeed(state.rngState ^ state.dayNumber * _daySpread)
      .rollPercent(_casualActionPercent);
  return isInterested ? _bestFreeAction(state, content, reserveRupiah: _casualReserveRupiah) : null;
}

PlayerAction? _bestFreeAction(
  GameState state,
  ContentBundle content, {
  int reserveRupiah = _carefulReserveRupiah,
}) {
  final level = content.levelOrNull(state.levelId);
  if (level == null || hasUsedDailyAction(state)) {
    return null;
  }
  DailyAction? bestAction;
  var bestScore = 0;
  for (final action in content.dailyActions) {
    if (!isDailyActionOffered(action, state, level, content) ||
        dailyActionCostRupiah(action, state, level, content) > state.stats.moneyRupiah) {
      continue;
    }
    final score = _dailyActionScore(action, state, level, content, reserveRupiah: reserveRupiah);
    if (score > bestScore) {
      bestAction = action;
      bestScore = score;
    }
  }
  return bestAction == null ? null : PlayerAction.dailyActionSelected(actionId: bestAction.id);
}

int _dailyActionScore(
  DailyAction action,
  GameState state,
  LevelDefinition level,
  ContentBundle content, {
  required int reserveRupiah,
}) {
  final moneyRupiah = state.stats.moneyRupiah;
  if (action.saveToGoalRupiah != null) {
    final routineCostRupiah = activeRoutines(
      state,
      level,
    ).fold<int>(0, (total, routine) => total - routine.effects.moneyRupiah);
    return _dailyBudgetRupiah(state, reserveRupiah) >= routineCostRupiah + _spareDailyBudgetRupiah
        ? _goalSavingScore
        : 0;
  }
  if (action.repaysDebtEarly) {
    final costRupiah = dailyActionCostRupiah(action, state, level, content);
    return moneyRupiah >= costRupiah * _repaymentReserveFactor ? _earlyRepaymentScore : 0;
  }
  final savedRupiah = [
    for (final routine in activeRoutines(state, level))
      if (routine.id == action.coversRoutineTomorrow) -routine.effects.moneyRupiah,
  ].fold<int>(0, (total, amount) => total + amount);
  return _effectsScore(state, action.effects, reserveRupiah) +
      savedRupiah * _scoreScale ~/ _rupiahPerPoint(moneyRupiah - reserveRupiah);
}

int _dailyBudgetRupiah(GameState state, int reserveRupiah) {
  final daysLeft = _daysPerMonth - state.dayNumber + 1;
  final spendableRupiah = state.stats.moneyRupiah - reserveRupiah;
  return spendableRupiah < 0 ? 0 : spendableRupiah ~/ (daysLeft < 1 ? 1 : daysLeft);
}

int _routineScore(GameState state, DailyRoutine routine, int reserveRupiah) {
  final rupiahPerPoint = (_dailyBudgetRupiah(state, reserveRupiah) ~/ _budgetSharePerPoint).clamp(
    _minRoutineRupiahPerPoint,
    _maxRoutineRupiahPerPoint,
  );
  final effects = routine.effects;
  final dailyScore =
      effects.moneyRupiah * _scoreScale ~/ rupiahPerPoint +
      _statScore(effects.energy, state.stats.energy) +
      _statScore(effects.mood, state.stats.mood) +
      _statScore(effects.relationships, state.stats.relationships);
  return dailyScore * _routineHorizonDays;
}

int _frugalChoice(GameState state, EventCard card) {
  return _bestChoiceIndex(card, (choice) {
    if (isRiskyChoice(choice)) {
      return _riskyChoiceScore;
    }
    return choice.effects.moneyRupiah + (choice.setRoutine?.effects.moneyRupiah ?? 0);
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

int _impulsiveChoice(GameState state, EventCard card) {
  return _bestChoiceIndex(
    card,
    (choice) => _balancedScore(state, choice, reserveRupiah: _casualReserveRupiah),
  );
}

int _casualChoice(GameState state, EventCard card) {
  final hesitation = _hesitationRngFor(state, card);
  return _bestChoiceIndex(card, (choice) {
    final hesitationScore = hesitation.nextIntInRange(
      min: -_hesitationPoints * _scoreScale,
      max: _hesitationPoints * _scoreScale,
    );
    return _balancedScore(state, choice, reserveRupiah: _casualReserveRupiah) + hesitationScore;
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

int _balancedScore(GameState state, Choice choice, {int reserveRupiah = _carefulReserveRupiah}) {
  if (isRiskyChoice(choice)) {
    return _riskyChoiceScore;
  }
  final routine = choice.setRoutine;
  return _effectsScore(state, choice.effects, reserveRupiah) +
      (routine == null ? 0 : _routineScore(state, routine, reserveRupiah));
}

int _effectsScore(GameState state, StatEffects effects, int reserveRupiah) {
  return effects.moneyRupiah *
          _scoreScale ~/
          _rupiahPerPoint(state.stats.moneyRupiah - reserveRupiah) +
      _statScore(effects.energy, state.stats.energy) +
      _statScore(effects.mood, state.stats.mood) +
      _statScore(effects.relationships, state.stats.relationships);
}

int _spenderChoice(GameState state, EventCard card) {
  return _bestChoiceIndex(card, (choice) {
    final effects = choice.setRoutine?.effects ?? choice.effects;
    return effects.mood + effects.energy + effects.relationships;
  });
}

int _alwaysBorrowChoice(GameState state, EventCard card) {
  final borrowIndex = card.choices.indexWhere((choice) => choice.takeLoan != null);
  return borrowIndex >= 0 ? borrowIndex : _impulsiveChoice(state, card);
}

int _alwaysGambleChoice(GameState state, EventCard card) {
  final gambleIndex = card.choices.indexWhere((choice) => choice.placeBet != null);
  return gambleIndex >= 0 ? gambleIndex : _impulsiveChoice(state, card);
}

int _alwaysInvestChoice(GameState state, EventCard card) {
  final investIndex = card.choices.indexWhere((choice) => choice.investIn != null);
  return investIndex >= 0 ? investIndex : _impulsiveChoice(state, card);
}

int _rupiahPerPoint(int spendableRupiah) {
  if (spendableRupiah < _tightMoneyRupiah) {
    return _rupiahPerPointWhenTight;
  }
  return spendableRupiah < _comfortableMoneyRupiah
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
