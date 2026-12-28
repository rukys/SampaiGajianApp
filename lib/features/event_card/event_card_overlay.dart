import 'package:material_ui/material_ui.dart';

import '../../app/theme/game_motion.dart';
import '../../app/theme/game_theme_context.dart';

class EventCardOverlay extends StatelessWidget {
  const EventCardOverlay({super.key, required this.card});

  final Widget? card;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: context.motionDuration(GameMotion.cardEnter),
      reverseDuration: context.motionDuration(GameMotion.cardExit),
      transitionBuilder: (child, animation) {
        final slide = CurvedAnimation(
          parent: animation,
          curve: GameMotion.cardEnterCurve,
          reverseCurve: GameMotion.cardExitCurve,
        );
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, _entryOffset),
              end: Offset.zero,
            ).animate(slide),
            child: child,
          ),
        );
      },
      child: switch (card) {
        final card? => _DimmedCard(key: card.key, child: card),
        null => const SizedBox.shrink(),
      },
    );
  }
}

const _entryOffset = 0.15;

class _DimmedCard extends StatelessWidget {
  const _DimmedCard({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    return Stack(
      fit: StackFit.expand,
      children: [
        AbsorbPointer(
          child: ColoredBox(color: context.gameColors.dimmer, child: const SizedBox.expand()),
        ),
        SingleChildScrollView(
          padding: EdgeInsets.symmetric(vertical: spacing.medium),
          child: child,
        ),
      ],
    );
  }
}
