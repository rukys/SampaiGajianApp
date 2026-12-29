import '../../core/content/event_category.dart';
import 'svg_assets.dart';

String categoryIconPath(EventCategory category) {
  return switch (category) {
    EventCategory.food => SvgAssets.reportFood,
    EventCategory.transport => SvgAssets.reportTransport,
    EventCategory.housing => SvgAssets.reportHousing,
    EventCategory.family => SvgAssets.reportFamily,
    EventCategory.social => SvgAssets.reportSocial,
    EventCategory.work => SvgAssets.reportWork,
    EventCategory.health => SvgAssets.reportHealth,
    EventCategory.shopping => SvgAssets.reportShopping,
    EventCategory.temptation => SvgAssets.loanApp,
    EventCategory.debt => SvgAssets.reportDebt,
    EventCategory.gambling => SvgAssets.bettingAd,
    EventCategory.investmentScam => SvgAssets.investmentGroup,
    EventCategory.other => SvgAssets.reportOther,
  };
}
