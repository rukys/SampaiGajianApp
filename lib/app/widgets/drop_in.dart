import 'package:material_ui/material_ui.dart';

import '../theme/game_motion.dart';

class DropIn extends StatefulWidget {
  const DropIn({super.key, required this.order, required this.child});

  final int order;
  final Widget child;

  @override
  State<DropIn> createState() => _DropInState();
}

class _DropInState extends State<DropIn> with SingleTickerProviderStateMixin {
  late final AnimationController _progress;
  late final Animation<double> _fall;
  var _hasStarted = false;

  @override
  void initState() {
    super.initState();
    final delay = GameMotion.dropInGap * widget.order;
    final total = delay + GameMotion.dropIn;
    _progress = AnimationController(vsync: this, duration: total);
    _fall = CurvedAnimation(
      parent: _progress,
      curve: Interval(
        delay.inMilliseconds / total.inMilliseconds,
        1,
        curve: GameMotion.dropInCurve,
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_hasStarted) {
      return;
    }
    _hasStarted = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      _progress.value = 1;
    } else {
      _progress.forward();
    }
  }

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _fall.drive(Tween(begin: const Offset(0, -1), end: Offset.zero)),
      child: AnimatedBuilder(
        animation: _fall,
        builder: (context, child) => Opacity(opacity: _fall.value.clamp(0, 1), child: child),
        child: widget.child,
      ),
    );
  }
}
