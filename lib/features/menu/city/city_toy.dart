import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../app/widgets/triggered_motion.dart';

class CityToy extends StatefulWidget {
  const CityToy({
    super.key,
    required this.size,
    required this.duration,
    required this.motion,
    required this.child,
    this.isTouchable = true,
    this.onTouched,
  });

  final double size;
  final Duration duration;
  final ValueWidgetBuilder<double> motion;
  final Widget child;
  final bool isTouchable;
  final VoidCallback? onTouched;

  @override
  State<CityToy> createState() => _CityToyState();
}

class _CityToyState extends State<CityToy> {
  var _touchCount = 0;

  void _react() {
    setState(() => _touchCount++);
    widget.onTouched?.call();
  }

  @override
  Widget build(BuildContext context) {
    final toy = SizedBox.square(
      dimension: widget.size,
      child: TriggeredMotion(
        trigger: _touchCount,
        duration: widget.duration,
        builder: widget.motion,
        child: widget.child,
      ),
    );
    if (!widget.isTouchable) {
      return toy;
    }
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        excludeFromSemantics: true,
        onTap: _react,
        child: toy,
      ),
    );
  }
}

double fadingSwing(double share, {required int swingCount}) {
  return math.sin(share * swingCount * 2 * math.pi) * (1 - share);
}

double fadingHop(double share, {required int hopCount}) {
  return math.sin(share * hopCount * math.pi).abs() * (1 - share);
}
