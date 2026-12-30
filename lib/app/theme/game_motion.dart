import 'package:material_ui/material_ui.dart';

abstract final class GameMotion {
  static const buttonPress = Duration(milliseconds: 80);
  static const buttonPressCurve = Curves.easeOut;
  static const cardEnter = Duration(milliseconds: 300);
  static const cardEnterCurve = Curves.easeOutBack;
  static const cardExit = Duration(milliseconds: 240);
  static const cardExitCurve = Curves.easeIn;
  static const cardPicturePop = Duration(milliseconds: 250);
  static const cardPicturePopCurve = Curves.easeOutBack;
  static const cardTypingPerCharacter = Duration(milliseconds: 14);
  static const cardTypingLongest = Duration(milliseconds: 1200);
  static const cardChoiceGap = Duration(milliseconds: 100);
  static const cardChoiceRise = Duration(milliseconds: 200);
  static const cardChoiceRiseCurve = Curves.easeOutCubic;
  static const revealSkip = Duration(milliseconds: 200);
  static const statBarChange = Duration(milliseconds: 400);
  static const statBarCurve = Curves.easeInOut;
  static const effectChipEnter = Duration(milliseconds: 150);
  static const effectChipHold = Duration(milliseconds: 1200);
  static const effectChipCurve = Curves.easeOut;
  static const sceneChange = Duration(milliseconds: 600);
  static const sceneChangeCurve = Curves.easeInOut;
  static const starAppear = Duration(milliseconds: 250);
  static const starGap = Duration(milliseconds: 150);
  static const starAppearCurve = Curves.easeOutBack;
  static const angkotPass = Duration(milliseconds: 2400);
  static const angkotPassCurve = Curves.easeInOut;
  static const sleepClose = Duration(milliseconds: 450);
  static const sleepCloseCurve = Curves.easeInQuad;
  static const sleepTimelapse = Duration(milliseconds: 1500);
  static const sleepTimelapseCurve = Curves.easeInOut;
  static const sleepOpen = Duration(milliseconds: 450);
  static const sleepOpenCurve = Curves.easeInQuad;
  static const moneyCount = Duration(milliseconds: 600);
  static const moneyCountCurve = Curves.easeOutCubic;
  static const coinFlight = Duration(milliseconds: 900);
  static const chatTyping = Duration(milliseconds: 900);
  static const chatReplyGap = Duration(milliseconds: 450);
  static const chatBubblePop = Duration(milliseconds: 250);
  static const chatBubblePopCurve = Curves.easeOutBack;
  static const dropIn = Duration(milliseconds: 350);
  static const dropInCurve = Curves.easeOutBack;
  static const dropInGap = Duration(milliseconds: 100);
  static const bellRing = Duration(milliseconds: 800);
  static const badgePop = Duration(milliseconds: 250);
  static const badgePopCurve = Curves.easeOutBack;

  static const statTrailChange = Duration(milliseconds: 900);
  static const statTrailCurve = Interval(0.4, 1, curve: Curves.easeInOut);
  static const statIconPulse = Duration(milliseconds: 300);

  static const effectChipGap = Duration(milliseconds: 60);
  static const effectChipPopCurve = Curves.easeOutBack;

  static const nightfall = Duration(milliseconds: 1400);
  static const nightfallCurve = Curves.easeInOut;

  static const characterReaction = Duration(milliseconds: 700);
  static const portraitChange = Duration(milliseconds: 250);
  static const greetingOpen = Duration(milliseconds: 200);
  static const greetingOpenCurve = Curves.easeOutCubic;

  static const screenShake = Duration(milliseconds: 400);

  static const phoneAppSwitch = Duration(milliseconds: 200);
  static const phoneAppSwitchCurve = Curves.easeOutCubic;

  static const dayCrossed = Duration(milliseconds: 500);
  static const dayCrossedCurve = Curves.easeInOut;

  static const paidStamp = Duration(milliseconds: 300);
  static const paidStampDelay = Duration(milliseconds: 350);
  static const paidStampCurve = Curves.easeInQuad;

  static const mapWalk = Duration(milliseconds: 1000);
  static const mapWalkCurve = Curves.easeInOut;

  static const titleDrop = Duration(milliseconds: 450);
  static const titleDropCurve = Curves.easeOutBack;

  static const endingRaysTurn = Duration(milliseconds: 1600);
  static const endingRaysTurnCurve = Curves.easeOutCubic;
  static const coinRain = Duration(milliseconds: 2600);

  static const receiptDelay = Duration(milliseconds: 240);
  static const receiptLine = Duration(milliseconds: 200);
  static const receiptLineGap = Duration(milliseconds: 140);
  static const receiptLinesLongest = Duration(milliseconds: 1000);
  static const receiptLineCurve = Curves.easeOut;

  static const savingsDrop = Duration(milliseconds: 1000);

  static const levelUnlock = Duration(milliseconds: 1600);
  static const mapScroll = Duration(milliseconds: 400);
  static const mapScrollCurve = Curves.easeInOut;

  static const angkotUnitsPerSecond = 62.0;
  static const angkotHop = Duration(milliseconds: 600);
  static const smokePuff = Duration(seconds: 6);
  static const cloudWidthsPerSecond = 0.05;
  static const towerWobble = Duration(milliseconds: 1200);
  static const cartSteam = Duration(milliseconds: 1800);
  static const breath = Duration(seconds: 4);

  static const reportBarGrow = Duration(milliseconds: 600);
  static const reportBarGap = Duration(milliseconds: 80);
  static const reportBarGrowCurve = Curves.easeOutCubic;
}
