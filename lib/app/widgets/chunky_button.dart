import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../assets/svg_assets.dart';
import '../theme/game_colors.dart';
import '../theme/game_theme_context.dart';
import 'game_svg.dart';
import 'pressable_depth.dart';

enum ChunkyButtonVariant { primary, secondary, danger }

class ChunkyButton extends StatelessWidget {
  const ChunkyButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = ChunkyButtonVariant.secondary,
  });

  final String label;
  final VoidCallback? onPressed;
  final ChunkyButtonVariant variant;

  bool get _isEnabled => onPressed != null;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final sizes = context.gameSizes;
    final palette = _ButtonPalette.of(variant: variant, colors: colors, isEnabled: _isEnabled);
    final semanticLabel = _isEnabled
        ? label
        : AppLocalizations.of(context).lockedButtonSemantics(label);
    return PressableDepth(
      semanticLabel: semanticLabel,
      onPressed: onPressed,
      faceColor: palette.face,
      depthColor: palette.depth,
      depth: shapes.depth,
      borderRadius: BorderRadius.circular(shapes.radiusMedium),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: sizes.buttonMinHeight - shapes.depth),
        child: Stack(
          alignment: Alignment.center,
          fit: StackFit.passthrough,
          children: [
            if (variant == ChunkyButtonVariant.primary && _isEnabled) const _ButtonShine(),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.gameSpacing.medium,
                vertical: context.gameSpacing.mediumSmall,
              ),
              child: _ButtonLabel(
                text: variant == ChunkyButtonVariant.primary ? label.toUpperCase() : label,
                color: palette.text,
                showsLock: !_isEnabled,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ButtonPalette {
  const _ButtonPalette({required this.face, required this.depth, required this.text});

  factory _ButtonPalette.of({
    required ChunkyButtonVariant variant,
    required GameColors colors,
    required bool isEnabled,
  }) {
    if (!isEnabled) {
      return _ButtonPalette(face: colors.disabled, depth: null, text: colors.ink);
    }
    return switch (variant) {
      ChunkyButtonVariant.primary => _ButtonPalette(
        face: colors.primary,
        depth: colors.primaryDepth,
        text: colors.ink,
      ),
      ChunkyButtonVariant.secondary => _ButtonPalette(
        face: colors.card,
        depth: colors.ink,
        text: colors.ink,
      ),
      ChunkyButtonVariant.danger => _ButtonPalette(
        face: colors.danger,
        depth: colors.ink,
        text: colors.card,
      ),
    };
  }

  final Color face;
  final Color? depth;
  final Color text;
}

class _ButtonShine extends StatelessWidget {
  const _ButtonShine();

  @override
  Widget build(BuildContext context) {
    final shapes = context.gameShapes;
    return Positioned(
      top: shapes.shineInset,
      left: shapes.radiusMedium,
      right: shapes.radiusMedium,
      height: shapes.shineThickness,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.gameColors.shine,
          borderRadius: BorderRadius.circular(shapes.shineThickness),
        ),
      ),
    );
  }
}

class _ButtonLabel extends StatelessWidget {
  const _ButtonLabel({required this.text, required this.color, required this.showsLock});

  final String text;
  final Color color;
  final bool showsLock;

  @override
  Widget build(BuildContext context) {
    final iconSize = context.gameSizes.statusIcon;
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (showsLock) ...[
          GameSvg(assetPath: SvgAssets.lock, size: Size.square(iconSize)),
          SizedBox(width: context.gameSpacing.small),
        ],
        Flexible(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: context.gameTypography.buttonLabel.copyWith(color: color),
          ),
        ),
      ],
    );
  }
}
