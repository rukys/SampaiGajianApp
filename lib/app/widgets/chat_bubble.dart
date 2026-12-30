import 'package:material_ui/material_ui.dart';

import '../theme/game_theme_context.dart';

enum ChatSender { contact, player }

class ChatBubble extends StatelessWidget {
  const ChatBubble({
    super.key,
    required this.text,
    required this.sender,
    this.senderName,
    this.avatar,
  }) : dots = null;

  const ChatBubble.typing({super.key, required Widget this.dots, this.avatar})
    : text = '',
      sender = ChatSender.contact,
      senderName = null;

  final String text;
  final ChatSender sender;
  final String? senderName;
  final Widget? avatar;
  final Widget? dots;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final spacing = context.gameSpacing;
    final sizes = context.gameSizes;
    final isFromPlayer = sender == ChatSender.player;
    final bubble = CustomPaint(
      painter: _BubblePainter(
        fillColor: isFromPlayer ? colors.sheet : colors.card,
        inkColor: colors.ink,
        outlineWidth: context.gameShapes.outlineThin,
        radius: context.gameShapes.radiusMedium,
        tailWidth: sizes.chatTail,
        tailOnLeft: !isFromPlayer,
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          spacing.mediumSmall + (isFromPlayer ? 0 : sizes.chatTail),
          spacing.small,
          spacing.mediumSmall + (isFromPlayer ? sizes.chatTail : 0),
          spacing.small,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (senderName case final name?) Text(name, style: context.gameTypography.labelMedium),
            dots ?? Text(text, style: context.gameTypography.bodyMedium),
          ],
        ),
      ),
    );
    return Row(
      mainAxisAlignment: isFromPlayer ? MainAxisAlignment.end : MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (!isFromPlayer)
          if (avatar case final avatar?) ...[
            SizedBox.square(dimension: sizes.avatarSmall, child: avatar),
            SizedBox(width: spacing.extraSmall),
          ],
        Flexible(child: bubble),
      ],
    );
  }
}

class _BubblePainter extends CustomPainter {
  const _BubblePainter({
    required this.fillColor,
    required this.inkColor,
    required this.outlineWidth,
    required this.radius,
    required this.tailWidth,
    required this.tailOnLeft,
  });

  final Color fillColor;
  final Color inkColor;
  final double outlineWidth;
  final double radius;
  final double tailWidth;
  final bool tailOnLeft;

  @override
  void paint(Canvas canvas, Size size) {
    final body = tailOnLeft
        ? Rect.fromLTRB(tailWidth, 0, size.width, size.height)
        : Rect.fromLTRB(0, 0, size.width - tailWidth, size.height);
    final bodyPath = Path()..addRRect(RRect.fromRectAndRadius(body, Radius.circular(radius)));
    final tipX = tailOnLeft ? 0.0 : size.width;
    final baseX = tailOnLeft ? body.left + radius : body.right - radius;
    final tailPath = Path()
      ..addPolygon([
        Offset(baseX, size.height - radius),
        Offset(tipX, size.height),
        Offset(baseX, size.height),
      ], true);
    final shape = Path.combine(PathOperation.union, bodyPath, tailPath);
    final outline = Paint()
      ..color = inkColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = outlineWidth
      ..strokeJoin = StrokeJoin.round;
    canvas
      ..drawPath(shape, Paint()..color = fillColor)
      ..drawPath(shape, outline);
  }

  @override
  bool shouldRepaint(_BubblePainter oldDelegate) {
    return oldDelegate.fillColor != fillColor ||
        oldDelegate.inkColor != inkColor ||
        oldDelegate.outlineWidth != outlineWidth ||
        oldDelegate.radius != radius ||
        oldDelegate.tailWidth != tailWidth ||
        oldDelegate.tailOnLeft != tailOnLeft;
  }
}
