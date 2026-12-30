abstract final class SvgAssets {
  static const rootPath = 'assets/svg/';
  static const star = 'assets/svg/level_icons/star.svg';
  static const lock = 'assets/svg/level_icons/lock.svg';
  static const energy = 'assets/svg/status_icons/energy.svg';
  static const money = 'assets/svg/status_icons/money.svg';
  static const mood = 'assets/svg/status_icons/mood.svg';
  static const relationships = 'assets/svg/status_icons/relationships.svg';
  static const back = 'assets/svg/app_icons/back.svg';
  static const close = 'assets/svg/app_icons/close.svg';
  static const settings = 'assets/svg/app_icons/settings.svg';
  static const info = 'assets/svg/app_icons/info.svg';
  static const chat = 'assets/svg/app_icons/chat.svg';
  static const wallet = 'assets/svg/app_icons/wallet.svg';
  static const notifications = 'assets/svg/app_icons/notifications.svg';
  static const plan = 'assets/svg/app_icons/plan.svg';
  static const piggyBank = 'assets/svg/app_icons/piggy_bank.svg';
  static const calendar = 'assets/svg/app_icons/calendar.svg';
  static const dimasNeutral = 'assets/svg/characters/dimas_neutral.svg';
  static const crackedPhone = 'assets/svg/events/cracked_phone.svg';
  static const loanApp = 'assets/svg/app_icons/loan_app.svg';
  static const bettingAd = 'assets/svg/app_icons/betting_ad.svg';
  static const investmentGroup = 'assets/svg/app_icons/investment_group.svg';
  static const reportFood = 'assets/svg/report_icons/food.svg';
  static const reportTransport = 'assets/svg/report_icons/transport.svg';
  static const reportHousing = 'assets/svg/report_icons/housing.svg';
  static const reportFamily = 'assets/svg/report_icons/family.svg';
  static const reportSocial = 'assets/svg/report_icons/social.svg';
  static const reportWork = 'assets/svg/report_icons/work.svg';
  static const reportHealth = 'assets/svg/report_icons/health.svg';
  static const reportShopping = 'assets/svg/report_icons/shopping.svg';
  static const reportDebt = 'assets/svg/report_icons/debt.svg';
  static const reportOther = 'assets/svg/report_icons/other.svg';
  static const waterTower = 'assets/svg/landmarks/water_tower.svg';
  static const factory = 'assets/svg/landmarks/factory.svg';
  static const market = 'assets/svg/landmarks/market.svg';
  static const baksoCart = 'assets/svg/landmarks/bakso_cart.svg';
  static const angkot = 'assets/svg/landmarks/angkot.svg';
  static const angkotBody = 'assets/svg/landmarks/angkot_body.svg';
  static const angkotWheel = 'assets/svg/landmarks/angkot_wheel.svg';
  static const cloud = 'assets/svg/landmarks/cloud.svg';
  static const cityPanorama = 'assets/svg/scenery/city_panorama.svg';
  static const newMonth = 'assets/svg/scenery/new_month.svg';

  static const _fullBodyFolder = 'characters/';

  static bool isFullBody(String contentPath) => contentPath.startsWith(_fullBodyFolder);

  static String illustration(String contentPath) => '$rootPath$contentPath.svg';
}
