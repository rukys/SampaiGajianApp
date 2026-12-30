import 'package:material_ui/material_ui.dart';

import '../theme/game_theme_context.dart';
import 'pressable_depth.dart';

class ActivityRow extends StatelessWidget {
  const ActivityRow({
    super.key,
    required this.label,
    required this.description,
    required this.semanticLabel,
    required this.leading,
    required this.onPressed,
  });

  final String label;
  final String description;
  final String semanticLabel;
  final Widget? leading;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final spacing = context.gameSpacing;
    final typography = context.gameTypography;
    final isEnabled = onPressed != null;
    final leading = this.leading;
    return PressableDepth(
      semanticLabel: semanticLabel,
      onPressed: onPressed,
      faceColor: isEnabled ? colors.card : colors.disabled,
      depthColor: isEnabled ? colors.ink : null,
      depth: shapes.depthSmall,
      borderRadius: BorderRadius.circular(shapes.radiusMedium),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: context.gameSizes.touchTarget),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: spacing.mediumSmall, vertical: spacing.small),
          child: Row(
            children: [
              if (leading != null) ...[leading, SizedBox(width: spacing.mediumSmall)],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(label, style: typography.titleMedium.copyWith(color: colors.ink)),
                    Text(description, style: typography.caption.copyWith(color: colors.ink)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
