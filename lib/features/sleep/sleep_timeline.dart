import 'package:material_ui/material_ui.dart';

import '../../app/theme/game_motion.dart';

abstract final class SleepTimeline {
  static final total = GameMotion.sleepClose + GameMotion.sleepTimelapse + GameMotion.sleepOpen;
  static final closedAt = _shareOf(GameMotion.sleepClose);
  static final openingAt = _shareOf(GameMotion.sleepClose + GameMotion.sleepTimelapse);

  static double closingShareAt(double progress) {
    return Interval(0, closedAt, curve: GameMotion.sleepCloseCurve).transform(progress);
  }

  static double nightShareAt(double progress) {
    return Interval(closedAt, openingAt, curve: GameMotion.sleepTimelapseCurve).transform(progress);
  }

  static double openingShareAt(double progress) {
    return Interval(openingAt, 1, curve: GameMotion.sleepOpenCurve).transform(progress);
  }

  static double _shareOf(Duration elapsed) => elapsed.inMilliseconds / total.inMilliseconds;
}
