import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/game_motion.dart';
import 'triggered_motion.dart';

class Shaker extends StatelessWidget {
  const Shaker({super.key, required this.shakeNumber, required this.child});

  static const _swingCount = 4;
  static const _largestSwing = 7.0;

  final int shakeNumber;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TriggeredMotion(
      trigger: shakeNumber,
      duration: GameMotion.screenShake,
      builder: (context, share, child) => Transform.translate(
        offset: Offset(
          math.sin(share * _swingCount * 2 * math.pi) * _largestSwing * (1 - share),
          0,
        ),
        child: child,
      ),
      child: child,
    );
  }
}
