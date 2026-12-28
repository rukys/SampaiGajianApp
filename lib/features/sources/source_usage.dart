import '../../core/content/city_price.dart';
import '../../core/content/content_bundle.dart';
import '../../core/content/content_ids.dart';
import '../../l10n/generated/app_localizations.dart';

Map<SourceId, List<String>> sourceUsageFor(ContentBundle content, AppLocalizations strings) {
  final usage = <SourceId, List<String>>{};
  void add(SourceId? sourceId, String label) {
    if (sourceId != null) {
      usage.putIfAbsent(sourceId, () => []).add(label);
    }
  }

  for (final level in content.levels) {
    add(level.salarySourceId, strings.sourceUseSalary(level.number));
    for (final expense in level.fixedExpenses) {
      add(expense.amountSourceId, expense.label);
    }
  }
  for (final price in content.city?.prices ?? const <CityPrice>[]) {
    add(price.sourceId, price.label);
  }
  for (final product in content.loanProducts) {
    add(product.interestRateSourceId, strings.sourceUseInterest(product.lenderName));
    add(product.lateFeeRateSourceId, strings.sourceUseLateFee(product.lenderName));
  }
  for (final contact in content.helpContacts) {
    add(contact.sourceId, contact.name);
  }
  return {
    for (final MapEntry(key: sourceId, value: labels) in usage.entries)
      sourceId: labels.toSet().toList(),
  };
}
