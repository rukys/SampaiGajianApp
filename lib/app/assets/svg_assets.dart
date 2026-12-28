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
  static const calendar = 'assets/svg/app_icons/calendar.svg';
  static const dimasNeutral = 'assets/svg/characters/dimas_neutral.svg';
  static const crackedPhone = 'assets/svg/events/cracked_phone.svg';

  static String illustration(String contentPath) => '$rootPath$contentPath.svg';
}
