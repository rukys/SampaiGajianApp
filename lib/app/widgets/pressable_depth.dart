import 'package:material_ui/material_ui.dart';

import '../theme/game_motion.dart';
import '../theme/game_theme_context.dart';
import 'game_feedback_scope.dart';

class PressableDepth extends StatefulWidget {
  const PressableDepth({
    super.key,
    required this.semanticLabel,
    required this.onPressed,
    required this.faceColor,
    required this.borderRadius,
    required this.child,
    this.depthColor,
    this.depth = 0,
    this.isSelected,
  });

  final String semanticLabel;
  final VoidCallback? onPressed;
  final Color faceColor;
  final Color? depthColor;
  final double depth;
  final BorderRadius borderRadius;
  final bool? isSelected;
  final Widget child;

  @override
  State<PressableDepth> createState() => _PressableDepthState();
}

class _PressableDepthState extends State<PressableDepth> {
  var _isPressed = false;
  var _isFocusHighlighted = false;

  bool get _isEnabled => widget.onPressed != null;

  void _activate() {
    final onPressed = widget.onPressed;
    if (onPressed == null) {
      return;
    }
    GameFeedbackScope.maybeOf(context)?.onButtonPressed();
    onPressed();
  }

  void _setPressed(bool isPressed) {
    if (_isPressed != isPressed) {
      setState(() => _isPressed = isPressed);
    }
  }

  void _setFocusHighlighted(bool isHighlighted) {
    setState(() => _isFocusHighlighted = isHighlighted);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final restingDepth = widget.depthColor == null ? 0.0 : widget.depth;
    final pressedDepth = restingDepth > shapes.depthPressed ? shapes.depthPressed : restingDepth;
    final currentDepth = _isPressed ? pressedDepth : restingDepth;
    final duration = context.motionDuration(GameMotion.buttonPress);
    final innerRadius = widget.borderRadius - BorderRadius.circular(shapes.outlineThick);
    final surface = AnimatedPadding(
      duration: duration,
      curve: GameMotion.buttonPressCurve,
      padding: EdgeInsets.only(top: restingDepth - currentDepth),
      child: AnimatedContainer(
        duration: duration,
        curve: GameMotion.buttonPressCurve,
        padding: EdgeInsets.only(bottom: currentDepth),
        decoration: BoxDecoration(
          color: widget.depthColor ?? widget.faceColor,
          borderRadius: widget.borderRadius,
          border: Border.all(color: colors.ink, width: shapes.outlineThick),
        ),
        child: ClipRRect(
          borderRadius: innerRadius,
          child: ColoredBox(color: widget.faceColor, child: widget.child),
        ),
      ),
    );
    return Semantics(
      container: true,
      button: true,
      enabled: _isEnabled,
      selected: widget.isSelected,
      label: widget.semanticLabel,
      onTap: _isEnabled ? _activate : null,
      excludeSemantics: true,
      child: FocusableActionDetector(
        enabled: _isEnabled,
        mouseCursor: _isEnabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onShowFocusHighlight: _setFocusHighlighted,
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (intent) {
              _activate();
              return null;
            },
          ),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: _isEnabled ? (details) => _setPressed(true) : null,
          onTapUp: _isEnabled ? (details) => _setPressed(false) : null,
          onTapCancel: _isEnabled ? () => _setPressed(false) : null,
          onTap: _isEnabled ? _activate : null,
          child: CustomPaint(
            foregroundPainter: _isFocusHighlighted
                ? _FocusRingPainter(
                    color: colors.info,
                    borderRadius: widget.borderRadius,
                    ringWidth: shapes.focusRingWidth,
                    gap: shapes.focusRingGap,
                  )
                : null,
            child: surface,
          ),
        ),
      ),
    );
  }
}

class _FocusRingPainter extends CustomPainter {
  const _FocusRingPainter({
    required this.color,
    required this.borderRadius,
    required this.ringWidth,
    required this.gap,
  });

  final Color color;
  final BorderRadius borderRadius;
  final double ringWidth;
  final double gap;

  @override
  void paint(Canvas canvas, Size size) {
    final outset = gap + ringWidth / 2;
    final ring = borderRadius.toRRect(Offset.zero & size).inflate(outset);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = ringWidth;
    canvas.drawRRect(ring, paint);
  }

  @override
  bool shouldRepaint(_FocusRingPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.borderRadius != borderRadius ||
        oldDelegate.ringWidth != ringWidth ||
        oldDelegate.gap != gap;
  }
}
