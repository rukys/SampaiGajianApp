import 'package:sampai_gajian/core/content/choice.dart';
import 'package:sampai_gajian/core/content/content_bundle.dart';
import 'package:sampai_gajian/core/content/content_ids.dart';
import 'package:sampai_gajian/core/content/credit_score_rules.dart';
import 'package:sampai_gajian/core/content/day_phase.dart';
import 'package:sampai_gajian/core/content/day_plan.dart';
import 'package:sampai_gajian/core/content/ending_definition.dart';
import 'package:sampai_gajian/core/content/ending_rules.dart';
import 'package:sampai_gajian/core/content/ending_type.dart';
import 'package:sampai_gajian/core/content/event_card.dart';
import 'package:sampai_gajian/core/content/event_category.dart';
import 'package:sampai_gajian/core/content/event_conditions.dart';
import 'package:sampai_gajian/core/content/fixed_expense.dart';
import 'package:sampai_gajian/core/content/gambling_offer.dart';
import 'package:sampai_gajian/core/content/gambling_rules.dart';
import 'package:sampai_gajian/core/content/investment_scheme.dart';
import 'package:sampai_gajian/core/content/level_definition.dart';
import 'package:sampai_gajian/core/content/loan_product.dart';
import 'package:sampai_gajian/core/content/phase_plan.dart';
import 'package:sampai_gajian/core/content/reference_source.dart';
import 'package:sampai_gajian/core/content/starting_stats.dart';
import 'package:sampai_gajian/core/content/stat_effects.dart';
import 'package:sampai_gajian/core/content/temptation_type.dart';
import 'package:sampai_gajian/core/engine/game_state.dart';
import 'package:sampai_gajian/core/engine/player_stats.dart';

const testLevelId = LevelId('level_test');
const testLevelNumber = 1;
const testSalaryRupiah = 3000000;
const testRentRupiah = 1000000;
const testFictionSourceId = SourceId('fiction_for_tests');
const testLoanProductId = LoanProductId('loan_test');
const testLoanPrincipalRupiah = 1000000;
const testLoanFeeRupiah = 100000;
const testLoanRatePerMillionPerDay = 4000;
const testLateFeeRatePerMillionPerDay = 10000;
const testLoanTenorDays = 2;
const testGamblingOfferId = GamblingOfferId('bet_test');
const testStakeRupiah = 50000;
const testPayoutRupiah = 80000;
const testWinChancePercent = 40;
const testAddictionPointsPerExtraWeight = 10;
const testInvestmentSchemeId = InvestmentSchemeId('scheme_test');
const testDepositRupiah = 300000;
const testNearZeroMoneyRupiah = 50000;
const testDebtLimitRupiah = 2000000;
const testBadDebtOverdueDays = 3;

const testEndingStars = {
  EndingType.secure: 3,
  EndingType.gettingBy: 2,
  EndingType.inDebt: 1,
  EndingType.burnout: 0,
  EndingType.estrangedFamily: 0,
};

Choice testChoice({
  String label = 'Pilih',
  StatEffects effects = const StatEffects(),
  List<String> setFlags = const [],
  List<String> clearFlags = const [],
  EventCategory? spendingCategory,
  LoanProductId? takeLoan,
  GamblingOfferId? placeBet,
  InvestmentSchemeId? investIn,
}) {
  return Choice(
    label: label,
    effects: effects,
    setFlags: setFlags,
    clearFlags: clearFlags,
    spendingCategory: spendingCategory,
    takeLoan: takeLoan,
    placeBet: placeBet,
    investIn: investIn,
  );
}

EventCard testCard(
  String id, {
  DayPhase phase = DayPhase.events,
  EventCategory category = EventCategory.food,
  int weight = 1,
  EventConditions conditions = const EventConditions(),
  bool followUpOnly = false,
  List<int> levels = const [testLevelNumber],
  List<Choice>? choices,
}) {
  return EventCard(
    id: EventId(id),
    levels: levels,
    category: category,
    phase: phase,
    weight: weight,
    conditions: conditions,
    followUpOnly: followUpOnly,
    title: 'Judul uji',
    text: 'Kejadian $id',
    choices: choices ?? [testChoice(label: 'A'), testChoice(label: 'B')],
  );
}

LevelDefinition testLevel({
  int daysPerRun = 3,
  int? salaryRupiah = testSalaryRupiah,
  List<FixedExpense>? fixedExpenses,
  StartingStats startingStats = const StartingStats(
    moneyRupiah: 0,
    energy: 50,
    mood: 50,
    relationships: 50,
  ),
  DayPlan dayPlan = const DayPlan(events: PhasePlan(minRandomCards: 1, maxRandomCards: 1)),
  EventId? exhaustedEventId,
}) {
  return LevelDefinition(
    id: testLevelId,
    number: testLevelNumber,
    characterName: 'Tokoh Uji',
    daysPerRun: daysPerRun,
    salaryRupiah: salaryRupiah,
    salarySourceId: testFictionSourceId,
    fixedExpenses:
        fixedExpenses ??
        const [
          FixedExpense(
            id: 'rent',
            label: 'Kos',
            category: EventCategory.housing,
            amountRupiah: testRentRupiah,
            amountSourceId: testFictionSourceId,
          ),
        ],
    startingStats: startingStats,
    dayPlan: dayPlan,
    exhaustedEventId: exhaustedEventId,
  );
}

LoanProduct testLoanProduct({int? interestRatePerMillionPerDay = testLoanRatePerMillionPerDay}) {
  return LoanProduct(
    id: testLoanProductId,
    type: TemptationType.illegalOnlineLoan,
    lenderName: 'Pinjam Kilat',
    principalRupiah: testLoanPrincipalRupiah,
    upfrontFeeRupiah: testLoanFeeRupiah,
    interestRatePerMillionPerDay: interestRatePerMillionPerDay,
    lateFeeRatePerMillionPerDay: testLateFeeRatePerMillionPerDay,
    tenorDays: testLoanTenorDays,
  );
}

GamblingOffer testGamblingOffer() {
  return const GamblingOffer(
    id: testGamblingOfferId,
    stakeRupiah: testStakeRupiah,
    payoutRupiah: testPayoutRupiah,
    winChancePercent: testWinChancePercent,
  );
}

InvestmentScheme testInvestmentScheme() {
  return const InvestmentScheme(
    id: testInvestmentSchemeId,
    name: 'Untung Uji',
    depositRupiah: testDepositRupiah,
    shownProfitPercent: 10,
    profitShownAfterDays: 1,
    collapseAfterDays: 3,
  );
}

List<EndingDefinition> testEndings() {
  return [
    for (final MapEntry(key: type, value: stars) in testEndingStars.entries)
      EndingDefinition(
        type: type,
        stars: stars,
        title: 'Akhir ${type.name}',
        text: 'Cerita ${type.name}',
        closingLine: 'Penutup ${type.name}',
        hint: 'Petunjuk ${type.name}',
      ),
  ];
}

ContentBundle testBundle({
  List<EventCard> cards = const [],
  LevelDefinition? level,
  List<LoanProduct>? loanProducts,
  GamblingOffer? gamblingOffer,
  InvestmentScheme? investmentScheme,
}) {
  return ContentBundle(
    levels: [level ?? testLevel()],
    eventCards: cards,
    endingRules: const EndingRules(
      nearZeroMoneyMaxRupiah: testNearZeroMoneyRupiah,
      debtLimitRupiah: testDebtLimitRupiah,
      badDebtOverdueDays: testBadDebtOverdueDays,
    ),
    endings: testEndings(),
    creditScoreRules: const CreditScoreRules(),
    loanProducts: loanProducts ?? [testLoanProduct()],
    gamblingRules: GamblingRules(
      addictionPointsPerExtraWeight: testAddictionPointsPerExtraWeight,
      offers: [gamblingOffer ?? testGamblingOffer()],
    ),
    investmentSchemes: [investmentScheme ?? testInvestmentScheme()],
    sources: const [
      ReferenceSource(
        id: testFictionSourceId,
        title: 'Angka fiksi untuk pengujian',
        publisher: 'Sampai Gajian',
        year: 2026,
      ),
    ],
  );
}

GameState testState({
  int dayNumber = 2,
  DayPhase phase = DayPhase.events,
  PlayerStats stats = const PlayerStats(
    moneyRupiah: 1000000,
    energy: 50,
    mood: 50,
    relationships: 50,
  ),
  List<String> flags = const [],
  List<EventId> pendingEventIds = const [],
  int rngState = 1,
}) {
  return GameState(
    levelId: testLevelId,
    dayNumber: dayNumber,
    phase: phase,
    stats: stats,
    salaryRupiah: testSalaryRupiah,
    flags: flags,
    pendingEventIds: pendingEventIds,
    rngState: rngState,
  );
}
