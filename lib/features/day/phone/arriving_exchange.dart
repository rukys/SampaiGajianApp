import 'package:material_ui/material_ui.dart';

import '../../../app/theme/game_motion.dart';
import '../../../app/theme/game_theme_context.dart';
import '../../../app/widgets/typing_dots.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'chat_exchange.dart';

class ArrivingExchange extends StatelessWidget {
  const ArrivingExchange({super.key, required this.exchange, required this.progress});

  static final duration =
      GameMotion.chatTyping + GameMotion.chatReplyGap + GameMotion.chatBubblePop;

  final ChatExchange exchange;
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: progress,
      builder: (context, child) {
        final elapsed = duration * progress.value;
        if (elapsed < GameMotion.chatTyping) {
          return Semantics(
            label: AppLocalizations.of(context).chatTyping(exchange.contactName),
            excludeSemantics: true,
            child: ContactTypingBubble(
              exchange: exchange,
              dots: TypingDots(typingShare: _shareOf(elapsed, GameMotion.chatTyping)),
            ),
          );
        }
        final sinceMessage = elapsed - GameMotion.chatTyping;
        final sinceReply = sinceMessage - GameMotion.chatReplyGap;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _PoppingBubble(
              share: _shareOf(sinceMessage, GameMotion.chatBubblePop),
              corner: Alignment.bottomLeft,
              child: ContactMessageBubble(exchange: exchange),
            ),
            if (!sinceReply.isNegative) ...[
              SizedBox(height: context.gameSpacing.small),
              _PoppingBubble(
                share: _shareOf(sinceReply, GameMotion.chatBubblePop),
                corner: Alignment.bottomRight,
                child: PlayerReplyBubble(exchange: exchange),
              ),
            ],
          ],
        );
      },
    );
  }

  static double _shareOf(Duration elapsed, Duration whole) {
    return (elapsed.inMicroseconds / whole.inMicroseconds).clamp(0.0, 1.0);
  }
}

class _PoppingBubble extends StatelessWidget {
  const _PoppingBubble({required this.share, required this.corner, required this.child});

  static const _startScale = 0.6;

  final double share;
  final Alignment corner;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final growth = GameMotion.chatBubblePopCurve.transform(share);
    return Opacity(
      opacity: share,
      child: Transform.scale(
        scale: _startScale + (1 - _startScale) * growth,
        alignment: corner,
        child: child,
      ),
    );
  }
}
