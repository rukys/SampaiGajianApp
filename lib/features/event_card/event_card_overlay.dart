import 'package:material_ui/material_ui.dart';

import '../../app/theme/game_motion.dart';
import '../../app/theme/game_theme_context.dart';
import 'card_exit.dart';

class EventCardOverlay extends StatelessWidget {
  const EventCardOverlay({
    super.key,
    required this.card,
    required this.effects,
    required this.exit,
  });

  final Widget? card;
  final Widget effects;
  final CardExit exit;

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    final card = this.card;
    return Stack(
      fit: StackFit.expand,
      children: [
        _Dimmer(isVisible: card != null),
        AnimatedSwitcher(
          layoutBuilder: (currentChild, previousChildren) => Stack(
            alignment: Alignment.bottomCenter,
            children: [...previousChildren, ?currentChild],
          ),
          duration: context.motionDuration(GameMotion.cardEnter),
          reverseDuration: context.motionDuration(GameMotion.cardExit),
          transitionBuilder: (child, animation) => _CardTransition(
            animation: animation,
            exit: exit,
            isLeaving: child.key != card?.key,
            child: child,
          ),
          child: card == null
              ? const SizedBox.shrink()
              : SingleChildScrollView(
                  key: card.key,
                  padding: EdgeInsets.symmetric(vertical: spacing.medium),
                  child: card,
                ),
        ),
        IgnorePointer(
          child: Align(
            alignment: card == null ? Alignment.bottomCenter : Alignment.topCenter,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: spacing.medium),
              child: effects,
            ),
          ),
        ),
      ],
    );
  }
}

class _CardTransition extends StatelessWidget {
  const _CardTransition({
    required this.animation,
    required this.exit,
    required this.isLeaving,
    required this.child,
  });

  static const _entryDrop = 0.35;
  static const _entryTilt = -0.06;
  static const _exitTilt = 0.18;
  static const _exitReach = 1.2;
  static const _fadeShare = 0.4;

  final Animation<double> animation;
  final CardExit exit;
  final bool isLeaving;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final isMoving = !animation.isCompleted;
        final (offset, tilt) = isLeaving ? _leavingPose() : _enteringPose();
        return IgnorePointer(
          ignoring: isMoving,
          child: ExcludeFocus(
            excluding: isMoving,
            child: Opacity(
              opacity: (animation.value / _fadeShare).clamp(0, 1),
              child: FractionalTranslation(
                translation: offset,
                child: Transform.rotate(angle: tilt, child: child),
              ),
            ),
          ),
        );
      },
      child: child,
    );
  }

  (Offset, double) _enteringPose() {
    final distanceLeft = 1 - GameMotion.cardEnterCurve.transform(animation.value);
    return (Offset(0, _entryDrop * distanceLeft), _entryTilt * distanceLeft);
  }

  (Offset, double) _leavingPose() {
    final travelled = GameMotion.cardExitCurve.transform(1 - animation.value);
    return switch (exit) {
      CardExit.left => (Offset(-_exitReach * travelled, 0), -_exitTilt * travelled),
      CardExit.up => (Offset(0, -_exitReach * travelled), 0),
      CardExit.right => (Offset(_exitReach * travelled, 0), _exitTilt * travelled),
    };
  }
}

class _Dimmer extends StatelessWidget {
  const _Dimmer({required this.isVisible});

  final bool isVisible;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !isVisible,
      child: AbsorbPointer(
        child: AnimatedOpacity(
          opacity: isVisible ? 1 : 0,
          duration: context.motionDuration(GameMotion.cardEnter),
          child: CustomPaint(
            painter: _DimmerPainter(
              color: context.gameColors.dimmer,
              screenSize: MediaQuery.sizeOf(context),
            ),
            child: const SizedBox.expand(),
          ),
        ),
      ),
    );
  }
}

class _DimmerPainter extends CustomPainter {
  const _DimmerPainter({required this.color, required this.screenSize});

  final Color color;
  final Size screenSize;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Rect.fromLTRB(-screenSize.width, 0, size.width + screenSize.width, screenSize.height),
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(_DimmerPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.screenSize != screenSize;
  }
}
