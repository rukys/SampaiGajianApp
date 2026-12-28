import '../../core/content/content_bundle.dart';
import '../../core/content/event_card.dart';
import '../../core/content/event_category.dart';
import '../../core/content/temptation_type.dart';

bool isAdvertisedTemptation(EventCard card, ContentBundle content) {
  final isAdCategory = switch (card.category) {
    EventCategory.gambling || EventCategory.investmentScam => true,
    EventCategory.food ||
    EventCategory.transport ||
    EventCategory.housing ||
    EventCategory.family ||
    EventCategory.social ||
    EventCategory.work ||
    EventCategory.health ||
    EventCategory.shopping ||
    EventCategory.temptation ||
    EventCategory.debt ||
    EventCategory.other => false,
  };
  return isAdCategory || _offersLoanOfType(card, content, TemptationType.illegalOnlineLoan);
}

bool isLegalLoanOffer(EventCard card, ContentBundle content) {
  return _offersLoanOfType(card, content, TemptationType.legalOnlineLoan);
}

bool _offersLoanOfType(EventCard card, ContentBundle content, TemptationType type) {
  return card.choices.any((choice) {
    final productId = choice.takeLoan;
    return productId != null && content.loanProductOrNull(productId)?.type == type;
  });
}

bool isGamblingCard(EventCard card) => card.category == EventCategory.gambling;
