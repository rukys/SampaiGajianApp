import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/game_motion.dart';

class RingingIcon extends StatefulWidget {
  const RingingIcon({super.key, required this.ringNumber, required this.child});

  final int ringNumber;
  final Widget child;

  @override
  State<RingingIcon> createState() => _RingingIconState();
}

class _RingingIconState extends State<RingingIcon> with SingleTickerProviderStateMixin {
  static const _swingCount = 4;
  static const _largestSwing = math.pi / 7;

  late final AnimationController _ring;

  @override
  void initState() {
    super.initState();
    _ring = AnimationController(vsync: this, duration: GameMotion.bellRing, value: 1);
  }

  @override
  void didUpdateWidget(RingingIcon oldWidget) {
    super.didUpdateWidget(oldWidget);
    final hasNewRing = widget.ringNumber > oldWidget.ringNumber;
    if (hasNewRing && !MediaQuery.disableAnimationsOf(context)) {
      _ring.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _ring.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ring,
      builder: (context, child) => Transform.rotate(
        angle:
            math.sin(_ring.value * _swingCount * 2 * math.pi) * _largestSwing * (1 - _ring.value),
        alignment: Alignment.topCenter,
        child: child,
      ),
      child: widget.child,
    );
  }
}
