import 'package:material_ui/material_ui.dart';

import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/game_svg.dart';
import '../../l10n/generated/app_localizations.dart';

class CategoryBar extends StatelessWidget {
  const CategoryBar({
    super.key,
    required this.iconPath,
    required this.label,
    required this.amount,
    required this.fraction,
  });

  final String iconPath;

  final String label;
  final String amount;
  final double fraction;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final typography = context.gameTypography;
    final radius = BorderRadius.circular(shapes.radiusSmall);
    return Semantics(
      label: AppLocalizations.of(context).reportCategoryBar(label, amount),
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              GameSvg(assetPath: iconPath, size: Size.square(context.gameSizes.statusIcon)),
              SizedBox(width: context.gameSpacing.small),
              Expanded(
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  spacing: context.gameSpacing.small,
                  children: [
                    Text(label, style: typography.bodyMedium),
                    Text(amount, style: typography.labelMedium),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: context.gameSpacing.extraSmall),
          Container(
            height: context.gameSizes.categoryBarHeight,
            decoration: BoxDecoration(
              color: colors.sheet,
              borderRadius: radius,
              border: Border.all(color: colors.ink, width: shapes.outlineThin),
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: fraction.clamp(0, 1),
                child: DecoratedBox(
                  decoration: BoxDecoration(color: colors.info, borderRadius: radius),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
