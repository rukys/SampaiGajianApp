import 'package:material_ui/material_ui.dart';

import '../theme/game_motion.dart';

class StagedReveal extends StatefulWidget {
  const StagedReveal({
    super.key,
    required this.total,
    required this.builder,
    this.isShownAtOnce = false,
  });

  final Duration total;
  final bool isShownAtOnce;
  final Widget Function(BuildContext context, Animation<double> progress) builder;

  @override
  State<StagedReveal> createState() => _StagedRevealState();
}

class _StagedRevealState extends State<StagedReveal> with SingleTickerProviderStateMixin {
  late final AnimationController _progress;
  var _hasStarted = false;
  var _isSkipping = false;

  @override
  void initState() {
    super.initState();
    _progress = AnimationController(vsync: this, duration: widget.total);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_hasStarted) {
      return;
    }
    _hasStarted = true;
    final isShownAtOnce =
        widget.isShownAtOnce ||
        MediaQuery.disableAnimationsOf(context) ||
        MediaQuery.accessibleNavigationOf(context);
    if (isShownAtOnce) {
      _progress.value = 1;
    } else {
      _progress.forward();
    }
  }

  void _skip() {
    if (_isSkipping || _progress.isCompleted) {
      return;
    }
    _isSkipping = true;
    _progress.animateTo(1, duration: GameMotion.revealSkip);
  }

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      excludeFromSemantics: true,
      onTap: _skip,
      child: widget.builder(context, _progress),
    );
  }
}

class RevealedStage extends StatelessWidget {
  const RevealedStage({
    super.key,
    required this.progress,
    required this.shareAt,
    required this.startOffset,
    required this.curve,
    required this.child,
  });

  final Animation<double> progress;
  final double Function(double progress) shareAt;
  final Offset startOffset;
  final Curve curve;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: progress,
      builder: (context, child) {
        final share = shareAt(progress.value);
        final arrived = curve.transform(share);
        final isArriving = share < 1;
        return IgnorePointer(
          ignoring: isArriving,
          child: ExcludeFocus(
            excluding: isArriving,
            child: Opacity(
              opacity: arrived.clamp(0, 1),
              child: Transform.translate(offset: startOffset * (1 - arrived), child: child),
            ),
          ),
        );
      },
      child: child,
    );
  }
}

double stageShare(
  double progress, {
  required Duration total,
  required Duration start,
  required Duration length,
}) {
  if (progress >= 1 || length == Duration.zero) {
    return 1;
  }
  final elapsed = total.inMicroseconds * progress;
  return ((elapsed - start.inMicroseconds) / length.inMicroseconds).clamp(0.0, 1.0);
}
