import '../../core/content/day_phase.dart';
import '../../core/content/event_category.dart';
import '../../l10n/generated/app_localizations.dart';

extension GameLabels on AppLocalizations {
  String phaseLabel(DayPhase phase) {
    return switch (phase) {
      DayPhase.morning => phaseMorning,
      DayPhase.midday => phaseMidday,
      DayPhase.events => phaseEvents,
      DayPhase.night => phaseNight,
    };
  }

  String categoryLabel(EventCategory category) {
    return switch (category) {
      EventCategory.food => categoryFood,
      EventCategory.transport => categoryTransport,
      EventCategory.housing => categoryHousing,
      EventCategory.family => categoryFamily,
      EventCategory.social => categorySocial,
      EventCategory.work => categoryWork,
      EventCategory.health => categoryHealth,
      EventCategory.shopping => categoryShopping,
      EventCategory.temptation => categoryTemptation,
      EventCategory.debt => categoryDebt,
      EventCategory.gambling => categoryGambling,
      EventCategory.investmentScam => categoryInvestmentScam,
      EventCategory.other => categoryOther,
    };
  }

  String phaseAdvanceLabel(DayPhase phase) {
    return switch (phase) {
      DayPhase.morning => startWorkButton,
      DayPhase.midday => finishWorkButton,
      DayPhase.events => goHomeButton,
      DayPhase.night => sleepButton,
    };
  }
}
