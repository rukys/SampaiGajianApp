import 'package:material_ui/material_ui.dart';

abstract final class GameMotion {
  static const buttonPress = Duration(milliseconds: 80);
  static const buttonPressCurve = Curves.easeOut;
  static const cardEnter = Duration(milliseconds: 250);
  static const cardEnterCurve = Curves.easeOutBack;
  static const cardExit = Duration(milliseconds: 200);
  static const cardExitCurve = Curves.easeIn;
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
}
