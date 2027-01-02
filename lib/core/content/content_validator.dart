import 'choice.dart';
import 'city_price.dart';
import 'content_bundle.dart';
import 'content_files.dart';
import 'content_ids.dart';
import 'content_problem.dart';
import 'content_validation_options.dart';
import 'daily_action.dart';
import 'daily_routine.dart';
import 'day_phase.dart';
import 'ending_definition.dart';
import 'ending_type.dart';
import 'event_card.dart';
import 'event_category.dart';
import 'event_conditions.dart';
import 'level_definition.dart';
import 'loan_product.dart';
import 'player_text_rules.dart';
import 'reference_source.dart';
import 'stat_effects.dart';
import 'temptation_type.dart';

const _minChoicesPerCard = 2;
const _maxChoicesPerCard = 3;
const eventTitleMaxLength = 24;
const _minStatValue = 0;
const _maxStatValue = 100;
const _maxChancePercent = 100;
const _minStars = 0;
const _percentScale = 100;

List<ContentProblem> validateContent(ContentBundle bundle, ContentValidationOptions options) {
  final validator = _ContentValidator(bundle, options);
  validator.validateEvents();
  validator.validateLevels();
  validator.validateDailyActions();
  validator.validatePersonalGoals();
  validator.validateEndings();
  validator.validateLoanProducts();
  validator.validateGambling();
  validator.validateInvestmentSchemes();
  validator.validateCity();
  validator.validateOfficialData();
  return validator.problems;
}

class _ContentValidator {
  _ContentValidator(this.bundle, this.options)
    : _levelNumbers = {for (final level in bundle.levels) level.number},
      _sourcesById = {for (final source in bundle.sources) source.id.value: source};

  final ContentBundle bundle;
  final ContentValidationOptions options;
  final List<ContentProblem> problems = [];
  final Set<int> _levelNumbers;
  final Map<String, ReferenceSource> _sourcesById;

  void _error(String location, String message) {
    problems.add(ContentProblem.error(location: location, message: message));
  }

  void _warning(String location, String message) {
    problems.add(ContentProblem.warning(location: location, message: message));
  }

  void validateEvents() {
    for (final card in bundle.eventCards) {
      final location = '${ContentFiles.eventsDirectory} ${card.id.value}';
      _validateCardShape(card, location);
      _validatePlayerText(card.text, location);
      _validatePlayerText(card.title, '$location title');
      if (card.title.length > eventTitleMaxLength) {
        _error(location, 'title paling panjang $eventTitleMaxLength huruf');
      }
      _validateIllustration(card.illustration, location);
      _validateNpc(card.npcId, location);
      if (card.calendarNote case final note?) {
        _validatePlayerText(note, '$location calendar_note');
      }
      _validateCardConditions(card, location);
      for (final (index, choice) in card.choices.indexed) {
        final choiceLocation = '$location choices[$index]';
        _validatePlayerText(choice.label, choiceLocation);
        _validateEffects(choice.effects, choiceLocation);
        _validateChoiceReferences(choice, choiceLocation);
        _validateWager(card, choice, choiceLocation);
        if (choice.setRoutine case final routine?) {
          _validateRoutine(routine, choiceLocation);
        }
      }
      _validateFreeChoice(card, location);
      _validateSchemeFitsLevels(card, location);
    }
  }

  void _validateCardShape(EventCard card, String location) {
    final choiceCount = card.choices.length;
    if (choiceCount < _minChoicesPerCard || choiceCount > _maxChoicesPerCard) {
      _error(location, 'jumlah pilihan harus $_minChoicesPerCard sampai $_maxChoicesPerCard');
    }
    if (card.levels.isEmpty) {
      _error(location, 'levels tidak boleh kosong');
    }
    for (final levelNumber in card.levels.where((number) => !_levelNumbers.contains(number))) {
      _error(location, 'level $levelNumber tidak ada di levels.json');
    }
    if (card.weight < 0) {
      _error(location, 'weight tidak boleh negatif');
    }
    if (!card.followUpOnly && card.weight == 0) {
      _error(location, 'weight 0 hanya untuk kartu follow_up_only');
    }
  }

  void _validateCardConditions(EventCard card, String location) {
    final conditions = card.conditions;
    if (conditions case EventConditions(:final minDay?, :final maxDay?) when minDay > maxDay) {
      _error(location, 'min_day lebih besar dari max_day');
    }
    if (conditions case EventConditions(:final minCreditScore?, :final maxCreditScore?)
        when minCreditScore > maxCreditScore) {
      _error(location, 'min_credit_score lebih besar dari max_credit_score');
    }
    final maxOccurrences = conditions.maxOccurrences;
    if (maxOccurrences != null && maxOccurrences < 1) {
      _error(location, 'max_occurrences minimal 1');
    }
  }

  void _validateChoiceReferences(Choice choice, String location) {
    if (choice.followUp case final followUp?) {
      if (bundle.eventCardOrNull(followUp.eventId) == null) {
        _error(location, 'follow_up.event_id "${followUp.eventId.value}" tidak ada');
      }
      if (followUp.afterDays < 1) {
        _error(location, 'follow_up.after_days minimal 1');
      }
    }
    final takeLoan = choice.takeLoan;
    if (takeLoan != null && bundle.loanProductOrNull(takeLoan) == null) {
      _error(location, 'take_loan "${takeLoan.value}" tidak ada di temptations.json');
    }
  }

  void _validateWager(EventCard card, Choice choice, String location) {
    final offerId = choice.placeBet;
    final schemeId = choice.investIn;
    final spendingCategory = choice.spendingCategory ?? card.category;
    if (offerId != null) {
      if (bundle.gamblingOfferOrNull(offerId) == null) {
        _error(location, 'place_bet "${offerId.value}" tidak ada di temptations.json');
      }
      if (choice.effects.gamblingAddiction <= 0) {
        _error(location, 'pilihan dengan place_bet wajib menaikkan gambling_addiction');
      }
      if (spendingCategory != EventCategory.gambling) {
        _error(location, 'pilihan dengan place_bet harus berkategori gambling');
      }
    }
    if (schemeId != null) {
      if (bundle.investmentSchemeOrNull(schemeId) == null) {
        _error(location, 'invest_in "${schemeId.value}" tidak ada di temptations.json');
      }
      if (spendingCategory != EventCategory.investmentScam) {
        _error(location, 'pilihan dengan invest_in harus berkategori investment_scam');
      }
    }
    final temptationCount = [offerId, schemeId, choice.takeLoan].nonNulls.length;
    if (temptationCount > 1) {
      _error(
        location,
        'satu pilihan hanya boleh punya salah satu dari take_loan, place_bet, invest_in',
      );
    }
    if ((offerId != null || schemeId != null) && choice.effects.moneyRupiah != 0) {
      _error(location, 'efek money harus 0, karena uangnya diatur di temptations.json');
    }
  }

  void _validateFreeChoice(EventCard card, String location) {
    final hasFreeChoice = card.choices.any(
      (choice) => choice.placeBet == null && choice.investIn == null,
    );
    if (!hasFreeChoice) {
      _error(location, 'harus ada pilihan tanpa place_bet dan invest_in');
    }
  }

  void _validateSchemeFitsLevels(EventCard card, String location) {
    if (card.followUpOnly) {
      return;
    }
    for (final choice in card.choices) {
      final schemeId = choice.investIn;
      final scheme = schemeId == null ? null : bundle.investmentSchemeOrNull(schemeId);
      if (scheme == null) {
        continue;
      }
      for (final level in bundle.levels.where((level) => card.levels.contains(level.number))) {
        final lastDepositDay = card.conditions.maxDay ?? level.daysPerRun;
        if (lastDepositDay + scheme.collapseAfterDays > level.daysPerRun) {
          _error(
            location,
            'max_day terlalu besar, dana belum hilang sebelum level ${level.number} selesai',
          );
        }
      }
    }
  }

  void _validateEffects(StatEffects effects, String location) {
    final statChanges = {
      'energy': effects.energy,
      'mood': effects.mood,
      'relationships': effects.relationships,
      'gambling_addiction': effects.gamblingAddiction,
    };
    for (final MapEntry(key: statName, value: change) in statChanges.entries) {
      if (change.abs() > options.maxAbsoluteStatEffect) {
        _error(location, 'efek $statName $change melewati batas ${options.maxAbsoluteStatEffect}');
      }
    }
    if (effects.moneyRupiah.abs() > options.maxAbsoluteMoneyEffectRupiah) {
      _error(location, 'efek money ${effects.moneyRupiah} melewati batas');
    }
  }

  void _validatePlayerText(String text, String location) {
    for (final violation in playerTextViolations(text, bannedTerms: options.bannedTerms)) {
      _error(location, violation);
    }
  }

  void _validateNpc(String? npcId, String location) {
    final city = bundle.city;
    if (npcId == null || city == null) {
      return;
    }
    if (city.characterOrNull(npcId) == null) {
      _error(location, 'npc_id "$npcId" tidak ada di city.json');
    }
  }

  void validateCity() {
    final city = bundle.city;
    if (city == null) {
      return;
    }
    final location = ContentFiles.cityPath;
    _validatePlayerText(city.name, location);
    final seenLevelNumbers = <int>{};
    for (final mapLocation in city.locations) {
      _validatePlayerText(mapLocation.name, location);
      if (!seenLevelNumbers.add(mapLocation.levelNumber)) {
        _error(location, 'lokasi level ${mapLocation.levelNumber} ditulis dua kali');
      }
    }
    for (final character in city.characters) {
      final characterLocation = '$location ${character.id}';
      _validatePlayerText(character.name, characterLocation);
      _validateIllustration(character.portrait, characterLocation);
    }
  }

  void _validateIllustration(String? illustration, String location) {
    final existingIllustrations = options.existingIllustrations;
    if (illustration == null || existingIllustrations == null) {
      return;
    }
    if (!existingIllustrations.contains(illustration)) {
      _error(location, 'ilustrasi "$illustration" tidak ada di assets/svg');
    }
  }

  void validateLevels() {
    for (final level in bundle.levels) {
      final location = '${ContentFiles.levelsPath} ${level.id.value}';
      _validatePlayerText(level.characterName, location);
      if (level.characterSummary case final summary?) {
        _validatePlayerText(summary, location);
      }
      _validateIllustration(level.portrait, location);
      if (level.expressions case final expressions?) {
        _validateIllustration(expressions.happy, location);
        _validateIllustration(expressions.stressed, location);
        _validateIllustration(expressions.sick, location);
      }
      _validateLevelReferences(level, location);
      _validateStartingStats(level, location);
      _validateStartingRoutines(level, location);
      _validateScheduledEvents(level, location);
      for (final phase in DayPhase.values) {
        _validatePhasePlan(level, phase, location);
      }
    }
  }

  void _validateLevelReferences(LevelDefinition level, String location) {
    final unlockAfterLevelId = level.unlockAfterLevelId;
    if (unlockAfterLevelId != null && bundle.levelOrNull(unlockAfterLevelId) == null) {
      _error(location, 'unlock_after_level_id "${unlockAfterLevelId.value}" tidak ada');
    }
    final exhaustedEventId = level.exhaustedEventId;
    if (exhaustedEventId != null && bundle.eventCardOrNull(exhaustedEventId) == null) {
      _error(location, 'exhausted_event_id "${exhaustedEventId.value}" tidak ada');
    }
    if (level.daysPerRun < 1) {
      _error(location, 'days_per_run minimal 1');
    }
  }

  void _validateRoutine(DailyRoutine routine, String location) {
    final routineLocation = '$location set_routine ${routine.id}';
    _validatePlayerText(routine.label, routineLocation);
    _validateEffects(routine.effects, routineLocation);
    _validateEffects(routine.effectsWhenBroke, routineLocation);
    if (routine.effectsWhenBroke.moneyRupiah != 0) {
      _error(routineLocation, 'effects_when_broke tidak boleh mengubah money');
    }
  }

  void _validateStartingRoutines(LevelDefinition level, String location) {
    final seenRoutineIds = <String>{};
    for (final routine in level.startingRoutines) {
      _validateRoutine(routine, '$location starting_routines');
      if (!seenRoutineIds.add(routine.id)) {
        _error(location, 'starting_routines "${routine.id}" ditulis dua kali');
      }
    }
  }

  void _validateScheduledEvents(LevelDefinition level, String location) {
    for (final scheduled in level.scheduledEvents) {
      final eventLocation = '$location scheduled_events ${scheduled.eventId.value}';
      for (final eventId in scheduled.possibleEventIds) {
        final card = bundle.eventCardOrNull(eventId);
        if (card == null) {
          _error('$location scheduled_events ${eventId.value}', 'kartu tidak ada');
        } else if (!card.levels.contains(level.number)) {
          _error(
            '$location scheduled_events ${eventId.value}',
            'kartu bukan untuk level ${level.number}',
          );
        }
      }
      if (scheduled.possibleEventIds.toSet().length < scheduled.possibleEventIds.length) {
        _error(eventLocation, 'alternative_event_ids memuat kartu yang sama');
      }
      if (scheduled.minDay < 1 ||
          scheduled.minDay > scheduled.maxDay ||
          scheduled.maxDay > level.daysPerRun) {
        _error(eventLocation, 'min_day dan max_day harus urut dan masuk hari 1 sampai akhir level');
      }
    }
  }

  void validateDailyActions() {
    for (final action in bundle.dailyActions) {
      final location = '${ContentFiles.plansPath} ${action.id.value}';
      _validatePlayerText(action.label, location);
      _validatePlayerText(action.description, location);
      _validateEffects(action.effects, location);
      _validateActionLevels(action, location);
      final depositRupiah = action.saveToGoalRupiah;
      if (depositRupiah != null && depositRupiah <= 0) {
        _error(location, 'save_to_goal_rupiah harus lebih dari 0');
      }
    }
  }

  void _validateActionLevels(DailyAction action, String location) {
    if (action.levels.isEmpty) {
      _error(location, 'levels tidak boleh kosong');
    }
    for (final levelNumber in action.levels) {
      final level = bundle.levels.where((level) => level.number == levelNumber).firstOrNull;
      if (level == null) {
        _error(location, 'level $levelNumber tidak ada di levels.json');
        continue;
      }
      final routineId = action.coversRoutineTomorrow;
      if (routineId != null && !level.startingRoutines.any((routine) => routine.id == routineId)) {
        _error(location, 'covers_routine_tomorrow "$routineId" tidak ada di level $levelNumber');
      }
      if (action.saveToGoalRupiah != null && bundle.goalsOf(levelNumber).isEmpty) {
        _error(location, 'level $levelNumber belum punya personal_goals');
      }
    }
  }

  void validatePersonalGoals() {
    for (final goal in bundle.personalGoals) {
      final location =
          '${ContentFiles.plansPath} personal_goals level ${goal.level} "${goal.title}"';
      if (!_levelNumbers.contains(goal.level)) {
        _error(location, 'level ${goal.level} tidak ada di levels.json');
      }
      for (final text in [goal.title, goal.reason, goal.reachedText, goal.missedText]) {
        _validatePlayerText(text, location);
      }
      _validateEffects(goal.reward, location);
      _validateIllustration(goal.illustration, location);
      if (goal.priceRupiah <= 0) {
        _error(location, 'price_rupiah harus lebih dari 0');
      }
      if (goal.reward.moneyRupiah != 0) {
        _error(location, 'reward tidak boleh berisi money');
      }
    }
  }

  void _validateStartingStats(LevelDefinition level, String location) {
    final stats = level.startingStats;
    for (final value in [stats.energy, stats.mood, stats.relationships]) {
      if (value < _minStatValue || value > _maxStatValue) {
        _error(location, 'starting_stats harus $_minStatValue sampai $_maxStatValue');
      }
    }
  }

  void _validatePhasePlan(LevelDefinition level, DayPhase phase, String location) {
    final plan = level.dayPlan.planFor(phase);
    final phaseLocation = '$location day_plan.${phase.name}';
    if (plan.minRandomCards < 0 || plan.minRandomCards > plan.maxRandomCards) {
      _error(phaseLocation, 'min_random_cards harus 0 sampai max_random_cards');
    }
    for (final slot in plan.slots) {
      if (slot.chancePercent < 0 || slot.chancePercent > _maxChancePercent) {
        _error(phaseLocation, 'chance_percent harus 0 sampai $_maxChancePercent');
      }
      final hasSlotCard = _drawableCards(
        level,
        phase,
      ).any((card) => card.category == slot.category);
      if (!hasSlotCard) {
        _error(phaseLocation, 'tidak ada kartu untuk slot ${slot.category.name}');
      }
    }
    _validateRandomCardCapacity(level, phase, phaseLocation);
  }

  void _validateRandomCardCapacity(LevelDefinition level, DayPhase phase, String location) {
    final plan = level.dayPlan.planFor(phase);
    if (plan.minRandomCards == 0) {
      return;
    }
    final neededCards = plan.minRandomCards * level.daysPerRun;
    final availableCards = _drawableCards(
      level,
      phase,
    ).fold<int>(0, (total, card) => total + (card.conditions.maxOccurrences ?? level.daysPerRun));
    if (availableCards < neededCards) {
      _error(location, 'kartu acak hanya cukup untuk $availableCards tarikan, butuh $neededCards');
    }
  }

  Iterable<EventCard> _drawableCards(LevelDefinition level, DayPhase phase) {
    return bundle.eventCards.where(
      (card) =>
          card.phase == phase &&
          card.levels.contains(level.number) &&
          !card.followUpOnly &&
          card.weight > 0,
    );
  }

  void validateEndings() {
    for (final type in EndingType.values) {
      final count = bundle.endings.where((ending) => ending.type == type).length;
      if (count != 1) {
        _error(ContentFiles.endingsPath, 'ending ${type.name} harus ada tepat satu kali');
      }
    }
    for (final ending in bundle.endings) {
      final location = '${ContentFiles.endingsPath} ${ending.type.name}';
      if (ending.stars < _minStars || ending.stars > maxEndingStars) {
        _error(location, 'stars harus $_minStars sampai $maxEndingStars');
      }
      for (final text in [ending.title, ending.text, ending.closingLine, ending.hint]) {
        _validatePlayerText(text, location);
      }
      _validateIllustration(ending.illustration, location);
    }
  }

  void validateLoanProducts() {
    for (final product in bundle.loanProducts) {
      final location = '${ContentFiles.temptationsPath} ${product.id.value}';
      _validatePlayerText(product.lenderName, location);
      if (product.principalRupiah <= 0) {
        _error(location, 'principal_rupiah harus lebih dari 0');
      }
      if (product.upfrontFeeRupiah < 0 || product.upfrontFeeRupiah >= product.principalRupiah) {
        _error(location, 'upfront_fee_rupiah harus 0 sampai di bawah principal_rupiah');
      }
      if (product.tenorDays < 1) {
        _error(location, 'tenor_days minimal 1');
      }
      _validateInstallments(product, location);
      _validateMissedPaymentEvent(product, location);
    }
    _validateIllegalLoansCostMore();
  }

  void _validateInstallments(LoanProduct product, String location) {
    if (product.installmentCount < 1) {
      _error(location, 'installment_count minimal 1');
    } else if (product.tenorDays % product.installmentCount != 0) {
      _error(location, 'tenor_days harus habis dibagi installment_count');
    }
  }

  void _validateMissedPaymentEvent(LoanProduct product, String location) {
    final eventId = product.missedPaymentEventId;
    if (eventId != null && bundle.eventCardOrNull(eventId) == null) {
      _error(location, 'missed_payment_event_id "${eventId.value}" tidak ada');
    }
  }

  void _validateIllegalLoansCostMore() {
    final legalRates = [
      for (final product in bundle.loanProducts)
        if (product.type == TemptationType.legalOnlineLoan) ?product.interestRatePerMillionPerDay,
    ];
    for (final product in bundle.loanProducts) {
      final rate = product.interestRatePerMillionPerDay;
      if (product.type != TemptationType.illegalOnlineLoan || rate == null) {
        continue;
      }
      if (legalRates.any((legalRate) => legalRate >= rate)) {
        _error(
          '${ContentFiles.temptationsPath} ${product.id.value}',
          'bunga pinjol ilegal harus lebih tinggi dari pinjol legal',
        );
      }
    }
  }

  void validateGambling() {
    final rules = bundle.gamblingRules;
    final extraWeightPoints = rules.addictionPointsPerExtraWeight;
    if (extraWeightPoints != null && extraWeightPoints < 1) {
      _error(ContentFiles.temptationsPath, 'addiction_points_per_extra_weight minimal 1');
    }
    for (final offer in rules.offers) {
      final location = '${ContentFiles.temptationsPath} ${offer.id.value}';
      if (offer.stakeRupiah <= 0 || offer.payoutRupiah <= 0) {
        _error(location, 'stake_rupiah dan payout_rupiah harus lebih dari 0');
      }
      if (offer.winChancePercent < 0 || offer.winChancePercent > _maxChancePercent) {
        _error(location, 'win_chance_percent harus 0 sampai $_maxChancePercent');
      }
      if (offer.payoutRupiah * offer.winChancePercent >= offer.stakeRupiah * _percentScale) {
        _error(location, 'nilai harapan judi harus negatif');
      }
    }
  }

  void validateInvestmentSchemes() {
    for (final scheme in bundle.investmentSchemes) {
      final location = '${ContentFiles.temptationsPath} ${scheme.id.value}';
      _validatePlayerText(scheme.name, location);
      if (scheme.depositRupiah <= 0) {
        _error(location, 'deposit_rupiah harus lebih dari 0');
      }
      if (scheme.shownProfitPercent < 1) {
        _error(location, 'shown_profit_percent minimal 1');
      }
      if (scheme.profitShownAfterDays < 1 ||
          scheme.collapseAfterDays <= scheme.profitShownAfterDays) {
        _error(location, 'collapse_after_days harus lebih besar dari profit_shown_after_days');
      }
    }
  }

  void validateOfficialData() {
    for (final level in bundle.levels) {
      final location = '${ContentFiles.levelsPath} ${level.id.value}';
      _validateOfficialNumber(
        location,
        'salary_rupiah',
        level.salaryRupiah,
        level.salarySourceId,
        isSourceRequired: true,
      );
      for (final expense in level.fixedExpenses) {
        _validateOfficialNumber(
          '$location ${expense.id}',
          'amount_rupiah',
          expense.amountRupiah,
          expense.amountSourceId,
          isSourceRequired: true,
        );
      }
    }
    for (final product in bundle.loanProducts) {
      final location = '${ContentFiles.temptationsPath} ${product.id.value}';
      _validateOfficialNumber(
        location,
        'interest_rate_per_million_per_day',
        product.interestRatePerMillionPerDay,
        product.interestRateSourceId,
        isSourceRequired: product.type == TemptationType.legalOnlineLoan,
      );
      _validateOfficialNumber(
        location,
        'late_fee_rate_per_million_per_day',
        product.lateFeeRatePerMillionPerDay,
        product.lateFeeRateSourceId,
        isSourceRequired: product.type == TemptationType.legalOnlineLoan,
      );
    }
    for (final price in bundle.city?.prices ?? const <CityPrice>[]) {
      _validateOfficialNumber(
        '${ContentFiles.cityPath} ${price.id}',
        'amount_rupiah',
        price.amountRupiah,
        price.sourceId,
        isSourceRequired: true,
      );
    }
    for (final contact in bundle.helpContacts) {
      _validateOfficialValue(
        '${ContentFiles.helpPath} ${contact.id}',
        'contact',
        hasValue: contact.contact != null,
        sourceId: contact.sourceId,
      );
    }
  }

  void _validateOfficialNumber(
    String location,
    String fieldName,
    int? value,
    SourceId? sourceId, {
    required bool isSourceRequired,
  }) {
    if (sourceId == null) {
      if (value == null) {
        _error(location, '$fieldName kosong tanpa source_id');
      } else if (isSourceRequired) {
        _error(location, '$fieldName adalah angka nyata, wajib punya source_id');
      }
      return;
    }
    _validateOfficialValue(location, fieldName, hasValue: value != null, sourceId: sourceId);
  }

  void _validateOfficialValue(
    String location,
    String fieldName, {
    required bool hasValue,
    required SourceId sourceId,
  }) {
    if (sourceId.isPendingOfficialData) {
      if (hasValue) {
        _error(location, '$fieldName harus null selama source_id pending_official_data');
      } else if (options.isReleaseBuild) {
        _error(location, '$fieldName masih menunggu data resmi');
      } else {
        _warning(location, '$fieldName masih menunggu data resmi');
      }
      return;
    }
    final source = _sourcesById[sourceId.value];
    if (source == null) {
      _error(location, 'source_id "${sourceId.value}" tidak ada di sources.json');
    }
    if (!hasValue) {
      _error(location, '$fieldName kosong padahal source_id sudah diisi');
    }
    if (source != null && source.isFiction) {
      if (options.isReleaseBuild) {
        _error(location, '$fieldName masih memakai angka fiksi');
      } else {
        _warning(location, '$fieldName memakai angka fiksi');
      }
    }
  }
}
