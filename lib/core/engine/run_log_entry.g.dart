// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'run_log_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DayStarted _$DayStartedFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DayStarted', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['day_number', 'type']);
      final val = DayStarted(
        dayNumber: $checkedConvert('day_number', (v) => (v as num).toInt()),
        $type: $checkedConvert('type', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'dayNumber': 'day_number', r'$type': 'type'});

Map<String, dynamic> _$DayStartedToJson(DayStarted instance) => <String, dynamic>{
  'day_number': instance.dayNumber,
  'type': instance.$type,
};

SalaryReceived _$SalaryReceivedFromJson(Map<String, dynamic> json) => $checkedCreate(
  'SalaryReceived',
  json,
  ($checkedConvert) {
    $checkKeys(json, allowedKeys: const ['day_number', 'amount_rupiah', 'type']);
    final val = SalaryReceived(
      dayNumber: $checkedConvert('day_number', (v) => (v as num).toInt()),
      amountRupiah: $checkedConvert('amount_rupiah', (v) => (v as num).toInt()),
      $type: $checkedConvert('type', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {'dayNumber': 'day_number', 'amountRupiah': 'amount_rupiah', r'$type': 'type'},
);

Map<String, dynamic> _$SalaryReceivedToJson(SalaryReceived instance) => <String, dynamic>{
  'day_number': instance.dayNumber,
  'amount_rupiah': instance.amountRupiah,
  'type': instance.$type,
};

FixedExpensePaid _$FixedExpensePaidFromJson(Map<String, dynamic> json) => $checkedCreate(
  'FixedExpensePaid',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const ['day_number', 'expense_id', 'category', 'amount_rupiah', 'type'],
    );
    final val = FixedExpensePaid(
      dayNumber: $checkedConvert('day_number', (v) => (v as num).toInt()),
      expenseId: $checkedConvert('expense_id', (v) => v as String),
      category: $checkedConvert('category', (v) => $enumDecode(_$EventCategoryEnumMap, v)),
      amountRupiah: $checkedConvert('amount_rupiah', (v) => (v as num).toInt()),
      $type: $checkedConvert('type', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'dayNumber': 'day_number',
    'expenseId': 'expense_id',
    'amountRupiah': 'amount_rupiah',
    r'$type': 'type',
  },
);

Map<String, dynamic> _$FixedExpensePaidToJson(FixedExpensePaid instance) => <String, dynamic>{
  'day_number': instance.dayNumber,
  'expense_id': instance.expenseId,
  'category': _$EventCategoryEnumMap[instance.category]!,
  'amount_rupiah': instance.amountRupiah,
  'type': instance.$type,
};

const _$EventCategoryEnumMap = {
  EventCategory.food: 'food',
  EventCategory.transport: 'transport',
  EventCategory.housing: 'housing',
  EventCategory.family: 'family',
  EventCategory.social: 'social',
  EventCategory.work: 'work',
  EventCategory.health: 'health',
  EventCategory.shopping: 'shopping',
  EventCategory.temptation: 'temptation',
  EventCategory.debt: 'debt',
  EventCategory.gambling: 'gambling',
  EventCategory.investmentScam: 'investment_scam',
  EventCategory.other: 'other',
};

CardDrawn _$CardDrawnFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CardDrawn', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['day_number', 'phase', 'event_id', 'type']);
      final val = CardDrawn(
        dayNumber: $checkedConvert('day_number', (v) => (v as num).toInt()),
        phase: $checkedConvert('phase', (v) => $enumDecode(_$DayPhaseEnumMap, v)),
        eventId: $checkedConvert('event_id', (v) => EventId.fromJson(v as String)),
        $type: $checkedConvert('type', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'dayNumber': 'day_number', 'eventId': 'event_id', r'$type': 'type'});

Map<String, dynamic> _$CardDrawnToJson(CardDrawn instance) => <String, dynamic>{
  'day_number': instance.dayNumber,
  'phase': _$DayPhaseEnumMap[instance.phase]!,
  'event_id': instance.eventId.toJson(),
  'type': instance.$type,
};

const _$DayPhaseEnumMap = {
  DayPhase.morning: 'morning',
  DayPhase.midday: 'midday',
  DayPhase.events: 'events',
  DayPhase.night: 'night',
};

ChoiceMade _$ChoiceMadeFromJson(Map<String, dynamic> json) => $checkedCreate(
  'ChoiceMade',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'day_number',
        'phase',
        'event_id',
        'choice_index',
        'spending_category',
        'money_delta_rupiah',
        'energy_delta',
        'mood_delta',
        'relationships_delta',
        'gambling_addiction_delta',
        'type',
      ],
    );
    final val = ChoiceMade(
      dayNumber: $checkedConvert('day_number', (v) => (v as num).toInt()),
      phase: $checkedConvert('phase', (v) => $enumDecode(_$DayPhaseEnumMap, v)),
      eventId: $checkedConvert('event_id', (v) => EventId.fromJson(v as String)),
      choiceIndex: $checkedConvert('choice_index', (v) => (v as num).toInt()),
      spendingCategory: $checkedConvert(
        'spending_category',
        (v) => $enumDecode(_$EventCategoryEnumMap, v),
      ),
      moneyDeltaRupiah: $checkedConvert('money_delta_rupiah', (v) => (v as num).toInt()),
      energyDelta: $checkedConvert('energy_delta', (v) => (v as num).toInt()),
      moodDelta: $checkedConvert('mood_delta', (v) => (v as num).toInt()),
      relationshipsDelta: $checkedConvert('relationships_delta', (v) => (v as num).toInt()),
      gamblingAddictionDelta: $checkedConvert(
        'gambling_addiction_delta',
        (v) => (v as num).toInt(),
      ),
      $type: $checkedConvert('type', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'dayNumber': 'day_number',
    'eventId': 'event_id',
    'choiceIndex': 'choice_index',
    'spendingCategory': 'spending_category',
    'moneyDeltaRupiah': 'money_delta_rupiah',
    'energyDelta': 'energy_delta',
    'moodDelta': 'mood_delta',
    'relationshipsDelta': 'relationships_delta',
    'gamblingAddictionDelta': 'gambling_addiction_delta',
    r'$type': 'type',
  },
);

Map<String, dynamic> _$ChoiceMadeToJson(ChoiceMade instance) => <String, dynamic>{
  'day_number': instance.dayNumber,
  'phase': _$DayPhaseEnumMap[instance.phase]!,
  'event_id': instance.eventId.toJson(),
  'choice_index': instance.choiceIndex,
  'spending_category': _$EventCategoryEnumMap[instance.spendingCategory]!,
  'money_delta_rupiah': instance.moneyDeltaRupiah,
  'energy_delta': instance.energyDelta,
  'mood_delta': instance.moodDelta,
  'relationships_delta': instance.relationshipsDelta,
  'gambling_addiction_delta': instance.gamblingAddictionDelta,
  'type': instance.$type,
};

RoutineFollowed _$RoutineFollowedFromJson(Map<String, dynamic> json) => $checkedCreate(
  'RoutineFollowed',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'day_number',
        'routine_id',
        'label',
        'category',
        'money_delta_rupiah',
        'energy_delta',
        'mood_delta',
        'relationships_delta',
        'is_broke',
        'is_covered',
        'type',
      ],
    );
    final val = RoutineFollowed(
      dayNumber: $checkedConvert('day_number', (v) => (v as num).toInt()),
      routineId: $checkedConvert('routine_id', (v) => v as String),
      label: $checkedConvert('label', (v) => v as String),
      category: $checkedConvert('category', (v) => $enumDecode(_$EventCategoryEnumMap, v)),
      moneyDeltaRupiah: $checkedConvert('money_delta_rupiah', (v) => (v as num).toInt()),
      energyDelta: $checkedConvert('energy_delta', (v) => (v as num).toInt()),
      moodDelta: $checkedConvert('mood_delta', (v) => (v as num).toInt()),
      relationshipsDelta: $checkedConvert('relationships_delta', (v) => (v as num).toInt()),
      isBroke: $checkedConvert('is_broke', (v) => v as bool? ?? false),
      isCovered: $checkedConvert('is_covered', (v) => v as bool? ?? false),
      $type: $checkedConvert('type', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'dayNumber': 'day_number',
    'routineId': 'routine_id',
    'moneyDeltaRupiah': 'money_delta_rupiah',
    'energyDelta': 'energy_delta',
    'moodDelta': 'mood_delta',
    'relationshipsDelta': 'relationships_delta',
    'isBroke': 'is_broke',
    'isCovered': 'is_covered',
    r'$type': 'type',
  },
);

Map<String, dynamic> _$RoutineFollowedToJson(RoutineFollowed instance) => <String, dynamic>{
  'day_number': instance.dayNumber,
  'routine_id': instance.routineId,
  'label': instance.label,
  'category': _$EventCategoryEnumMap[instance.category]!,
  'money_delta_rupiah': instance.moneyDeltaRupiah,
  'energy_delta': instance.energyDelta,
  'mood_delta': instance.moodDelta,
  'relationships_delta': instance.relationshipsDelta,
  'is_broke': instance.isBroke,
  'is_covered': instance.isCovered,
  'type': instance.$type,
};

DailyActionTaken _$DailyActionTakenFromJson(Map<String, dynamic> json) => $checkedCreate(
  'DailyActionTaken',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'day_number',
        'phase',
        'action_id',
        'category',
        'money_delta_rupiah',
        'energy_delta',
        'mood_delta',
        'relationships_delta',
        'type',
      ],
    );
    final val = DailyActionTaken(
      dayNumber: $checkedConvert('day_number', (v) => (v as num).toInt()),
      phase: $checkedConvert('phase', (v) => $enumDecode(_$DayPhaseEnumMap, v)),
      actionId: $checkedConvert('action_id', (v) => DailyActionId.fromJson(v as String)),
      category: $checkedConvert('category', (v) => $enumDecode(_$EventCategoryEnumMap, v)),
      moneyDeltaRupiah: $checkedConvert('money_delta_rupiah', (v) => (v as num).toInt()),
      energyDelta: $checkedConvert('energy_delta', (v) => (v as num).toInt()),
      moodDelta: $checkedConvert('mood_delta', (v) => (v as num).toInt()),
      relationshipsDelta: $checkedConvert('relationships_delta', (v) => (v as num).toInt()),
      $type: $checkedConvert('type', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'dayNumber': 'day_number',
    'actionId': 'action_id',
    'moneyDeltaRupiah': 'money_delta_rupiah',
    'energyDelta': 'energy_delta',
    'moodDelta': 'mood_delta',
    'relationshipsDelta': 'relationships_delta',
    r'$type': 'type',
  },
);

Map<String, dynamic> _$DailyActionTakenToJson(DailyActionTaken instance) => <String, dynamic>{
  'day_number': instance.dayNumber,
  'phase': _$DayPhaseEnumMap[instance.phase]!,
  'action_id': instance.actionId.toJson(),
  'category': _$EventCategoryEnumMap[instance.category]!,
  'money_delta_rupiah': instance.moneyDeltaRupiah,
  'energy_delta': instance.energyDelta,
  'mood_delta': instance.moodDelta,
  'relationships_delta': instance.relationshipsDelta,
  'type': instance.$type,
};

GoalDeposited _$GoalDepositedFromJson(Map<String, dynamic> json) => $checkedCreate(
  'GoalDeposited',
  json,
  ($checkedConvert) {
    $checkKeys(json, allowedKeys: const ['day_number', 'amount_rupiah', 'type']);
    final val = GoalDeposited(
      dayNumber: $checkedConvert('day_number', (v) => (v as num).toInt()),
      amountRupiah: $checkedConvert('amount_rupiah', (v) => (v as num).toInt()),
      $type: $checkedConvert('type', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {'dayNumber': 'day_number', 'amountRupiah': 'amount_rupiah', r'$type': 'type'},
);

Map<String, dynamic> _$GoalDepositedToJson(GoalDeposited instance) => <String, dynamic>{
  'day_number': instance.dayNumber,
  'amount_rupiah': instance.amountRupiah,
  'type': instance.$type,
};

GoalReached _$GoalReachedFromJson(Map<String, dynamic> json) => $checkedCreate(
  'GoalReached',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'day_number',
        'category',
        'price_rupiah',
        'energy_delta',
        'mood_delta',
        'relationships_delta',
        'type',
      ],
    );
    final val = GoalReached(
      dayNumber: $checkedConvert('day_number', (v) => (v as num).toInt()),
      category: $checkedConvert('category', (v) => $enumDecode(_$EventCategoryEnumMap, v)),
      priceRupiah: $checkedConvert('price_rupiah', (v) => (v as num).toInt()),
      energyDelta: $checkedConvert('energy_delta', (v) => (v as num).toInt()),
      moodDelta: $checkedConvert('mood_delta', (v) => (v as num).toInt()),
      relationshipsDelta: $checkedConvert('relationships_delta', (v) => (v as num).toInt()),
      $type: $checkedConvert('type', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'dayNumber': 'day_number',
    'priceRupiah': 'price_rupiah',
    'energyDelta': 'energy_delta',
    'moodDelta': 'mood_delta',
    'relationshipsDelta': 'relationships_delta',
    r'$type': 'type',
  },
);

Map<String, dynamic> _$GoalReachedToJson(GoalReached instance) => <String, dynamic>{
  'day_number': instance.dayNumber,
  'category': _$EventCategoryEnumMap[instance.category]!,
  'price_rupiah': instance.priceRupiah,
  'energy_delta': instance.energyDelta,
  'mood_delta': instance.moodDelta,
  'relationships_delta': instance.relationshipsDelta,
  'type': instance.$type,
};

GoalSavingsWithdrawn _$GoalSavingsWithdrawnFromJson(Map<String, dynamic> json) => $checkedCreate(
  'GoalSavingsWithdrawn',
  json,
  ($checkedConvert) {
    $checkKeys(json, allowedKeys: const ['day_number', 'phase', 'amount_rupiah', 'type']);
    final val = GoalSavingsWithdrawn(
      dayNumber: $checkedConvert('day_number', (v) => (v as num).toInt()),
      phase: $checkedConvert('phase', (v) => $enumDecode(_$DayPhaseEnumMap, v)),
      amountRupiah: $checkedConvert('amount_rupiah', (v) => (v as num).toInt()),
      $type: $checkedConvert('type', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {'dayNumber': 'day_number', 'amountRupiah': 'amount_rupiah', r'$type': 'type'},
);

Map<String, dynamic> _$GoalSavingsWithdrawnToJson(GoalSavingsWithdrawn instance) =>
    <String, dynamic>{
      'day_number': instance.dayNumber,
      'phase': _$DayPhaseEnumMap[instance.phase]!,
      'amount_rupiah': instance.amountRupiah,
      'type': instance.$type,
    };

GoalSavingsReturned _$GoalSavingsReturnedFromJson(Map<String, dynamic> json) => $checkedCreate(
  'GoalSavingsReturned',
  json,
  ($checkedConvert) {
    $checkKeys(json, allowedKeys: const ['day_number', 'amount_rupiah', 'type']);
    final val = GoalSavingsReturned(
      dayNumber: $checkedConvert('day_number', (v) => (v as num).toInt()),
      amountRupiah: $checkedConvert('amount_rupiah', (v) => (v as num).toInt()),
      $type: $checkedConvert('type', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {'dayNumber': 'day_number', 'amountRupiah': 'amount_rupiah', r'$type': 'type'},
);

Map<String, dynamic> _$GoalSavingsReturnedToJson(GoalSavingsReturned instance) => <String, dynamic>{
  'day_number': instance.dayNumber,
  'amount_rupiah': instance.amountRupiah,
  'type': instance.$type,
};

LoanTaken _$LoanTakenFromJson(Map<String, dynamic> json) => $checkedCreate(
  'LoanTaken',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'day_number',
        'debt_number',
        'loan_product_id',
        'temptation_type',
        'principal_rupiah',
        'received_rupiah',
        'type',
      ],
    );
    final val = LoanTaken(
      dayNumber: $checkedConvert('day_number', (v) => (v as num).toInt()),
      debtNumber: $checkedConvert('debt_number', (v) => (v as num).toInt()),
      loanProductId: $checkedConvert('loan_product_id', (v) => LoanProductId.fromJson(v as String)),
      temptationType: $checkedConvert(
        'temptation_type',
        (v) => $enumDecode(_$TemptationTypeEnumMap, v),
      ),
      principalRupiah: $checkedConvert('principal_rupiah', (v) => (v as num).toInt()),
      receivedRupiah: $checkedConvert('received_rupiah', (v) => (v as num).toInt()),
      $type: $checkedConvert('type', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'dayNumber': 'day_number',
    'debtNumber': 'debt_number',
    'loanProductId': 'loan_product_id',
    'temptationType': 'temptation_type',
    'principalRupiah': 'principal_rupiah',
    'receivedRupiah': 'received_rupiah',
    r'$type': 'type',
  },
);

Map<String, dynamic> _$LoanTakenToJson(LoanTaken instance) => <String, dynamic>{
  'day_number': instance.dayNumber,
  'debt_number': instance.debtNumber,
  'loan_product_id': instance.loanProductId.toJson(),
  'temptation_type': _$TemptationTypeEnumMap[instance.temptationType]!,
  'principal_rupiah': instance.principalRupiah,
  'received_rupiah': instance.receivedRupiah,
  'type': instance.$type,
};

const _$TemptationTypeEnumMap = {
  TemptationType.legalOnlineLoan: 'legal_online_loan',
  TemptationType.illegalOnlineLoan: 'illegal_online_loan',
  TemptationType.payLater: 'pay_later',
  TemptationType.onlineGambling: 'online_gambling',
  TemptationType.investmentScam: 'investment_scam',
};

BetSettled _$BetSettledFromJson(Map<String, dynamic> json) => $checkedCreate(
  'BetSettled',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const ['day_number', 'offer_id', 'stake_rupiah', 'payout_rupiah', 'type'],
    );
    final val = BetSettled(
      dayNumber: $checkedConvert('day_number', (v) => (v as num).toInt()),
      offerId: $checkedConvert('offer_id', (v) => GamblingOfferId.fromJson(v as String)),
      stakeRupiah: $checkedConvert('stake_rupiah', (v) => (v as num).toInt()),
      payoutRupiah: $checkedConvert('payout_rupiah', (v) => (v as num).toInt()),
      $type: $checkedConvert('type', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'dayNumber': 'day_number',
    'offerId': 'offer_id',
    'stakeRupiah': 'stake_rupiah',
    'payoutRupiah': 'payout_rupiah',
    r'$type': 'type',
  },
);

Map<String, dynamic> _$BetSettledToJson(BetSettled instance) => <String, dynamic>{
  'day_number': instance.dayNumber,
  'offer_id': instance.offerId.toJson(),
  'stake_rupiah': instance.stakeRupiah,
  'payout_rupiah': instance.payoutRupiah,
  'type': instance.$type,
};

InvestmentCollapsed _$InvestmentCollapsedFromJson(Map<String, dynamic> json) => $checkedCreate(
  'InvestmentCollapsed',
  json,
  ($checkedConvert) {
    $checkKeys(json, allowedKeys: const ['day_number', 'scheme_id', 'lost_rupiah', 'type']);
    final val = InvestmentCollapsed(
      dayNumber: $checkedConvert('day_number', (v) => (v as num).toInt()),
      schemeId: $checkedConvert('scheme_id', (v) => InvestmentSchemeId.fromJson(v as String)),
      lostRupiah: $checkedConvert('lost_rupiah', (v) => (v as num).toInt()),
      $type: $checkedConvert('type', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'dayNumber': 'day_number',
    'schemeId': 'scheme_id',
    'lostRupiah': 'lost_rupiah',
    r'$type': 'type',
  },
);

Map<String, dynamic> _$InvestmentCollapsedToJson(InvestmentCollapsed instance) => <String, dynamic>{
  'day_number': instance.dayNumber,
  'scheme_id': instance.schemeId.toJson(),
  'lost_rupiah': instance.lostRupiah,
  'type': instance.$type,
};

InterestCharged _$InterestChargedFromJson(Map<String, dynamic> json) => $checkedCreate(
  'InterestCharged',
  json,
  ($checkedConvert) {
    $checkKeys(json, allowedKeys: const ['day_number', 'debt_number', 'amount_rupiah', 'type']);
    final val = InterestCharged(
      dayNumber: $checkedConvert('day_number', (v) => (v as num).toInt()),
      debtNumber: $checkedConvert('debt_number', (v) => (v as num).toInt()),
      amountRupiah: $checkedConvert('amount_rupiah', (v) => (v as num).toInt()),
      $type: $checkedConvert('type', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'dayNumber': 'day_number',
    'debtNumber': 'debt_number',
    'amountRupiah': 'amount_rupiah',
    r'$type': 'type',
  },
);

Map<String, dynamic> _$InterestChargedToJson(InterestCharged instance) => <String, dynamic>{
  'day_number': instance.dayNumber,
  'debt_number': instance.debtNumber,
  'amount_rupiah': instance.amountRupiah,
  'type': instance.$type,
};

LateFeeCharged _$LateFeeChargedFromJson(Map<String, dynamic> json) => $checkedCreate(
  'LateFeeCharged',
  json,
  ($checkedConvert) {
    $checkKeys(json, allowedKeys: const ['day_number', 'debt_number', 'amount_rupiah', 'type']);
    final val = LateFeeCharged(
      dayNumber: $checkedConvert('day_number', (v) => (v as num).toInt()),
      debtNumber: $checkedConvert('debt_number', (v) => (v as num).toInt()),
      amountRupiah: $checkedConvert('amount_rupiah', (v) => (v as num).toInt()),
      $type: $checkedConvert('type', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'dayNumber': 'day_number',
    'debtNumber': 'debt_number',
    'amountRupiah': 'amount_rupiah',
    r'$type': 'type',
  },
);

Map<String, dynamic> _$LateFeeChargedToJson(LateFeeCharged instance) => <String, dynamic>{
  'day_number': instance.dayNumber,
  'debt_number': instance.debtNumber,
  'amount_rupiah': instance.amountRupiah,
  'type': instance.$type,
};

DebtRepaid _$DebtRepaidFromJson(Map<String, dynamic> json) => $checkedCreate(
  'DebtRepaid',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'day_number',
        'debt_number',
        'amount_rupiah',
        'remaining_installments',
        'type',
      ],
    );
    final val = DebtRepaid(
      dayNumber: $checkedConvert('day_number', (v) => (v as num).toInt()),
      debtNumber: $checkedConvert('debt_number', (v) => (v as num).toInt()),
      amountRupiah: $checkedConvert('amount_rupiah', (v) => (v as num).toInt()),
      remainingInstallments: $checkedConvert(
        'remaining_installments',
        (v) => (v as num?)?.toInt() ?? 0,
      ),
      $type: $checkedConvert('type', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'dayNumber': 'day_number',
    'debtNumber': 'debt_number',
    'amountRupiah': 'amount_rupiah',
    'remainingInstallments': 'remaining_installments',
    r'$type': 'type',
  },
);

Map<String, dynamic> _$DebtRepaidToJson(DebtRepaid instance) => <String, dynamic>{
  'day_number': instance.dayNumber,
  'debt_number': instance.debtNumber,
  'amount_rupiah': instance.amountRupiah,
  'remaining_installments': instance.remainingInstallments,
  'type': instance.$type,
};

DebtPaymentMissed _$DebtPaymentMissedFromJson(Map<String, dynamic> json) => $checkedCreate(
  'DebtPaymentMissed',
  json,
  ($checkedConvert) {
    $checkKeys(json, allowedKeys: const ['day_number', 'debt_number', 'amount_due_rupiah', 'type']);
    final val = DebtPaymentMissed(
      dayNumber: $checkedConvert('day_number', (v) => (v as num).toInt()),
      debtNumber: $checkedConvert('debt_number', (v) => (v as num).toInt()),
      amountDueRupiah: $checkedConvert('amount_due_rupiah', (v) => (v as num).toInt()),
      $type: $checkedConvert('type', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'dayNumber': 'day_number',
    'debtNumber': 'debt_number',
    'amountDueRupiah': 'amount_due_rupiah',
    r'$type': 'type',
  },
);

Map<String, dynamic> _$DebtPaymentMissedToJson(DebtPaymentMissed instance) => <String, dynamic>{
  'day_number': instance.dayNumber,
  'debt_number': instance.debtNumber,
  'amount_due_rupiah': instance.amountDueRupiah,
  'type': instance.$type,
};

CreditScoreChanged _$CreditScoreChangedFromJson(Map<String, dynamic> json) => $checkedCreate(
  'CreditScoreChanged',
  json,
  ($checkedConvert) {
    $checkKeys(json, allowedKeys: const ['day_number', 'previous_score', 'new_score', 'type']);
    final val = CreditScoreChanged(
      dayNumber: $checkedConvert('day_number', (v) => (v as num).toInt()),
      previousScore: $checkedConvert('previous_score', (v) => (v as num?)?.toInt()),
      newScore: $checkedConvert('new_score', (v) => (v as num).toInt()),
      $type: $checkedConvert('type', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'dayNumber': 'day_number',
    'previousScore': 'previous_score',
    'newScore': 'new_score',
    r'$type': 'type',
  },
);

Map<String, dynamic> _$CreditScoreChangedToJson(CreditScoreChanged instance) => <String, dynamic>{
  'day_number': instance.dayNumber,
  'previous_score': instance.previousScore,
  'new_score': instance.newScore,
  'type': instance.$type,
};

ForcedEventScheduled _$ForcedEventScheduledFromJson(Map<String, dynamic> json) => $checkedCreate(
  'ForcedEventScheduled',
  json,
  ($checkedConvert) {
    $checkKeys(json, allowedKeys: const ['day_number', 'event_id', 'due_day', 'type']);
    final val = ForcedEventScheduled(
      dayNumber: $checkedConvert('day_number', (v) => (v as num).toInt()),
      eventId: $checkedConvert('event_id', (v) => EventId.fromJson(v as String)),
      dueDay: $checkedConvert('due_day', (v) => (v as num).toInt()),
      $type: $checkedConvert('type', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'dayNumber': 'day_number',
    'eventId': 'event_id',
    'dueDay': 'due_day',
    r'$type': 'type',
  },
);

Map<String, dynamic> _$ForcedEventScheduledToJson(ForcedEventScheduled instance) =>
    <String, dynamic>{
      'day_number': instance.dayNumber,
      'event_id': instance.eventId.toJson(),
      'due_day': instance.dueDay,
      'type': instance.$type,
    };

RunEnded _$RunEndedFromJson(Map<String, dynamic> json) => $checkedCreate('RunEnded', json, (
  $checkedConvert,
) {
  $checkKeys(json, allowedKeys: const ['day_number', 'ending_type', 'type']);
  final val = RunEnded(
    dayNumber: $checkedConvert('day_number', (v) => (v as num).toInt()),
    endingType: $checkedConvert('ending_type', (v) => $enumDecode(_$EndingTypeEnumMap, v)),
    $type: $checkedConvert('type', (v) => v as String?),
  );
  return val;
}, fieldKeyMap: const {'dayNumber': 'day_number', 'endingType': 'ending_type', r'$type': 'type'});

Map<String, dynamic> _$RunEndedToJson(RunEnded instance) => <String, dynamic>{
  'day_number': instance.dayNumber,
  'ending_type': _$EndingTypeEnumMap[instance.endingType]!,
  'type': instance.$type,
};

const _$EndingTypeEnumMap = {
  EndingType.secure: 'secure',
  EndingType.gettingBy: 'getting_by',
  EndingType.inDebt: 'in_debt',
  EndingType.burnout: 'burnout',
  EndingType.estrangedFamily: 'estranged_family',
};
