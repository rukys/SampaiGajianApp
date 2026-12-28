import 'package:material_ui/material_ui.dart';

import '../../app/theme/game_motion.dart';
import '../../app/theme/game_theme_context.dart';

const _entryOffset = Offset(0, 0.15);

class EventCardOverlay extends StatelessWidget {
  const EventCardOverlay({super.key, required this.card, required this.effects});

  final Widget? card;
  final Widget effects;

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    final card = this.card;
    return Stack(
      fit: StackFit.expand,
      children: [
        _Dimmer(isVisible: card != null),
        AnimatedSwitcher(
          duration: context.motionDuration(GameMotion.cardEnter),
          reverseDuration: context.motionDuration(GameMotion.cardExit),
          transitionBuilder: (child, animation) =>
              _CardTransition(animation: animation, child: child),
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
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(bottom: spacing.medium),
              child: effects,
            ),
          ),
        ),
      ],
    );
  }
}

class _CardTransition extends StatelessWidget {
  const _CardTransition({required this.animation, required this.child});

  final Animation<double> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final slide = animation.drive(
      Tween<Offset>(
        begin: _entryOffset,
        end: Offset.zero,
      ).chain(CurveTween(curve: GameMotion.cardEnterCurve)),
    );
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final isMoving = !animation.isCompleted;
        return IgnorePointer(
          ignoring: isMoving,
          child: ExcludeFocus(excluding: isMoving, child: child ?? const SizedBox.shrink()),
        );
      },
      child: FadeTransition(
        opacity: animation,
        child: SlideTransition(position: slide, child: child),
      ),
    );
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
