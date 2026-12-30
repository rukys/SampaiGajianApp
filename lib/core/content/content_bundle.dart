import 'city.dart';
import 'content_ids.dart';
import 'credit_score_rules.dart';
import 'daily_action.dart';
import 'ending_definition.dart';
import 'ending_rules.dart';
import 'ending_type.dart';
import 'event_card.dart';
import 'gambling_offer.dart';
import 'gambling_rules.dart';
import 'help_contact.dart';
import 'investment_scheme.dart';
import 'level_definition.dart';
import 'loan_product.dart';
import 'personal_goal.dart';
import 'reference_source.dart';

class ContentBundle {
  ContentBundle({
    required List<LevelDefinition> levels,
    required List<EventCard> eventCards,
    required this.endingRules,
    required List<EndingDefinition> endings,
    required this.creditScoreRules,
    required List<LoanProduct> loanProducts,
    this.gamblingRules = const GamblingRules(),
    List<InvestmentScheme> investmentSchemes = const [],
    required List<ReferenceSource> sources,
    this.city,
    List<HelpContact> helpContacts = const [],
    List<DailyAction> dailyActions = const [],
    List<PersonalGoal> personalGoals = const [],
  }) : levels = List.unmodifiable(levels),
       eventCards = List.unmodifiable(_sortedById(eventCards)),
       endings = List.unmodifiable(endings),
       loanProducts = List.unmodifiable(loanProducts),
       investmentSchemes = List.unmodifiable(investmentSchemes),
       sources = List.unmodifiable(sources),
       helpContacts = List.unmodifiable(helpContacts),
       dailyActions = List.unmodifiable(dailyActions),
       personalGoals = List.unmodifiable(personalGoals),
       _eventCardsById = Map.unmodifiable({for (final card in eventCards) card.id: card}),
       _loanProductsById = Map.unmodifiable({
         for (final product in loanProducts) product.id: product,
       });

  final List<LevelDefinition> levels;
  final List<EventCard> eventCards;
  final EndingRules endingRules;
  final List<EndingDefinition> endings;
  final CreditScoreRules creditScoreRules;
  final List<LoanProduct> loanProducts;
  final GamblingRules gamblingRules;
  final List<InvestmentScheme> investmentSchemes;
  final List<ReferenceSource> sources;
  final City? city;
  final List<HelpContact> helpContacts;
  final List<DailyAction> dailyActions;
  final List<PersonalGoal> personalGoals;
  final Map<EventId, EventCard> _eventCardsById;
  final Map<LoanProductId, LoanProduct> _loanProductsById;

  static List<EventCard> _sortedById(List<EventCard> cards) {
    final sortedCards = List<EventCard>.of(cards);
    sortedCards.sort((first, second) => first.id.value.compareTo(second.id.value));
    return sortedCards;
  }

  EventCard? eventCardOrNull(EventId id) => _eventCardsById[id];

  LoanProduct? loanProductOrNull(LoanProductId id) => _loanProductsById[id];

  GamblingOffer? gamblingOfferOrNull(GamblingOfferId id) {
    for (final offer in gamblingRules.offers) {
      if (offer.id == id) {
        return offer;
      }
    }
    return null;
  }

  InvestmentScheme? investmentSchemeOrNull(InvestmentSchemeId id) {
    for (final scheme in investmentSchemes) {
      if (scheme.id == id) {
        return scheme;
      }
    }
    return null;
  }

  DailyAction? dailyActionOrNull(DailyActionId id) {
    for (final action in dailyActions) {
      if (action.id == id) {
        return action;
      }
    }
    return null;
  }

  PersonalGoal? goalOrNull(int levelNumber) {
    for (final goal in personalGoals) {
      if (goal.level == levelNumber) {
        return goal;
      }
    }
    return null;
  }

  LevelDefinition? levelOrNull(LevelId id) {
    for (final level in levels) {
      if (level.id == id) {
        return level;
      }
    }
    return null;
  }

  EndingDefinition? endingOrNull(EndingType type) {
    for (final ending in endings) {
      if (ending.type == type) {
        return ending;
      }
    }
    return null;
  }
}
