import 'package:material_ui/material_ui.dart';

@immutable
class GameSizes extends ThemeExtension<GameSizes> {
  const GameSizes({
    required this.touchTarget,
    required this.buttonMinHeight,
    required this.circleButton,
    required this.avatarLarge,
    required this.avatarSmall,
    required this.goalThumbnailWidth,
    required this.levelNode,
    required this.levelNodeNumber,
    required this.appTile,
    required this.appIcon,
    required this.statusIcon,
    required this.statBarHeight,
    required this.star,
    required this.starSmall,
    required this.starCenterScale,
    required this.creditBox,
    required this.badge,
    required this.ribbonTail,
    required this.ribbonDrop,
    required this.ribbonNotch,
    required this.chatTail,
    required this.portrait,
    required this.eventIllustrationAspect,
    required this.calendarCell,
    required this.categoryBarHeight,
    required this.buntingHeight,
    required this.avatarFaceScale,
    required this.loadingIllustrationWidth,
    required this.panoramaWidth,
    required this.cloud,
    required this.piggyBank,
    required this.mapVehicle,
    required this.mapLandmark,
    required this.endingIllustrationAspect,
    required this.endingIllustrationWidth,
    required this.sleepClock,
    required this.sleepOrb,
    required this.sleepReminderWidth,
    required this.shareCardWidth,
    required this.shareIllustrationWidth,
  });

  static const standard = GameSizes(
    touchTarget: 48,
    buttonMinHeight: 56,
    circleButton: 48,
    avatarLarge: 64,
    avatarSmall: 32,
    goalThumbnailWidth: 96,
    levelNode: 72,
    levelNodeNumber: 32,
    appTile: 56,
    appIcon: 32,
    statusIcon: 24,
    statBarHeight: 16,
    star: 32,
    starSmall: 16,
    starCenterScale: 1.25,
    creditBox: 32,
    badge: 24,
    ribbonTail: 28,
    ribbonDrop: 8,
    ribbonNotch: 10,
    chatTail: 10,
    portrait: 128,
    eventIllustrationAspect: 1.5,
    calendarCell: 40,
    categoryBarHeight: 12,
    buntingHeight: 40,
    avatarFaceScale: 1.9,
    loadingIllustrationWidth: 240,
    panoramaWidth: 420,
    cloud: 112,
    piggyBank: 48,
    mapVehicle: 48,
    mapLandmark: 64,
    endingIllustrationAspect: 0.75,
    endingIllustrationWidth: 180,
    sleepClock: 120,
    sleepOrb: 72,
    sleepReminderWidth: 280,
    shareIllustrationWidth: 120,
    shareCardWidth: 360,
  );

  final double touchTarget;
  final double buttonMinHeight;
  final double circleButton;
  final double avatarLarge;
  final double avatarSmall;
  final double goalThumbnailWidth;
  final double levelNode;
  final double levelNodeNumber;
  final double appTile;
  final double appIcon;
  final double statusIcon;
  final double statBarHeight;
  final double star;
  final double starSmall;
  final double starCenterScale;
  final double creditBox;
  final double badge;
  final double ribbonTail;
  final double ribbonDrop;
  final double ribbonNotch;
  final double chatTail;
  final double portrait;
  final double eventIllustrationAspect;
  final double calendarCell;
  final double categoryBarHeight;
  final double buntingHeight;
  final double avatarFaceScale;
  final double loadingIllustrationWidth;
  final double panoramaWidth;
  final double cloud;
  final double piggyBank;
  final double mapVehicle;
  final double mapLandmark;
  final double endingIllustrationAspect;
  final double endingIllustrationWidth;
  final double sleepClock;
  final double sleepOrb;
  final double sleepReminderWidth;
  final double shareIllustrationWidth;
  final double shareCardWidth;

  @override
  GameSizes copyWith({
    double? touchTarget,
    double? buttonMinHeight,
    double? circleButton,
    double? avatarLarge,
    double? avatarSmall,
    double? goalThumbnailWidth,
    double? levelNode,
    double? levelNodeNumber,
    double? appTile,
    double? appIcon,
    double? statusIcon,
    double? statBarHeight,
    double? star,
    double? starSmall,
    double? starCenterScale,
    double? creditBox,
    double? badge,
    double? ribbonTail,
    double? ribbonDrop,
    double? ribbonNotch,
    double? chatTail,
    double? portrait,
    double? eventIllustrationAspect,
    double? calendarCell,
    double? categoryBarHeight,
    double? buntingHeight,
    double? avatarFaceScale,
    double? loadingIllustrationWidth,
    double? panoramaWidth,
    double? cloud,
    double? piggyBank,
    double? mapVehicle,
    double? mapLandmark,
    double? endingIllustrationAspect,
    double? endingIllustrationWidth,
    double? sleepClock,
    double? sleepOrb,
    double? sleepReminderWidth,
    double? shareIllustrationWidth,
    double? shareCardWidth,
  }) {
    return GameSizes(
      touchTarget: touchTarget ?? this.touchTarget,
      buttonMinHeight: buttonMinHeight ?? this.buttonMinHeight,
      circleButton: circleButton ?? this.circleButton,
      avatarLarge: avatarLarge ?? this.avatarLarge,
      avatarSmall: avatarSmall ?? this.avatarSmall,
      goalThumbnailWidth: goalThumbnailWidth ?? this.goalThumbnailWidth,
      levelNode: levelNode ?? this.levelNode,
      levelNodeNumber: levelNodeNumber ?? this.levelNodeNumber,
      appTile: appTile ?? this.appTile,
      appIcon: appIcon ?? this.appIcon,
      statusIcon: statusIcon ?? this.statusIcon,
      statBarHeight: statBarHeight ?? this.statBarHeight,
      star: star ?? this.star,
      starSmall: starSmall ?? this.starSmall,
      starCenterScale: starCenterScale ?? this.starCenterScale,
      creditBox: creditBox ?? this.creditBox,
      badge: badge ?? this.badge,
      ribbonTail: ribbonTail ?? this.ribbonTail,
      ribbonDrop: ribbonDrop ?? this.ribbonDrop,
      ribbonNotch: ribbonNotch ?? this.ribbonNotch,
      chatTail: chatTail ?? this.chatTail,
      portrait: portrait ?? this.portrait,
      eventIllustrationAspect: eventIllustrationAspect ?? this.eventIllustrationAspect,
      calendarCell: calendarCell ?? this.calendarCell,
      categoryBarHeight: categoryBarHeight ?? this.categoryBarHeight,
      buntingHeight: buntingHeight ?? this.buntingHeight,
      avatarFaceScale: avatarFaceScale ?? this.avatarFaceScale,
      loadingIllustrationWidth: loadingIllustrationWidth ?? this.loadingIllustrationWidth,
      panoramaWidth: panoramaWidth ?? this.panoramaWidth,
      cloud: cloud ?? this.cloud,
      piggyBank: piggyBank ?? this.piggyBank,
      mapVehicle: mapVehicle ?? this.mapVehicle,
      mapLandmark: mapLandmark ?? this.mapLandmark,
      endingIllustrationAspect: endingIllustrationAspect ?? this.endingIllustrationAspect,
      endingIllustrationWidth: endingIllustrationWidth ?? this.endingIllustrationWidth,
      sleepClock: sleepClock ?? this.sleepClock,
      sleepOrb: sleepOrb ?? this.sleepOrb,
      sleepReminderWidth: sleepReminderWidth ?? this.sleepReminderWidth,
      shareIllustrationWidth: shareIllustrationWidth ?? this.shareIllustrationWidth,
      shareCardWidth: shareCardWidth ?? this.shareCardWidth,
    );
  }

  @override
  GameSizes lerp(GameSizes? other, double t) {
    const halfway = 0.5;
    if (other == null || t < halfway) {
      return this;
    }
    return other;
  }
}
