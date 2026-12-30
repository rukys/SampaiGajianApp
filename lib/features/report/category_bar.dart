import 'package:material_ui/material_ui.dart';

import '../../app/formatting/rupiah_format.dart';
import '../../app/theme/game_motion.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/entrance_motion.dart';
import '../../app/widgets/game_svg.dart';
import '../../l10n/generated/app_localizations.dart';

class CategoryBar extends StatelessWidget {
  const CategoryBar({
    super.key,
    required this.iconPath,
    required this.label,
    required this.amountRupiah,
    required this.fraction,
    required this.order,
  });

  final String iconPath;
  final String label;
  final int amountRupiah;
  final double fraction;
  final int order;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final typography = context.gameTypography;
    final radius = BorderRadius.circular(shapes.radiusSmall);
    return Semantics(
      label: AppLocalizations.of(context).reportCategoryBar(label, formatRupiah(amountRupiah)),
      excludeSemantics: true,
      child: EntranceMotion(
        duration: GameMotion.reportBarGrow,
        delay: GameMotion.reportBarGap * order,
        curve: GameMotion.reportBarGrowCurve,
        builder: (context, share, child) => Column(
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
                      Text(
                        formatRupiah((amountRupiah * share).round()),
                        style: typography.labelMedium,
                      ),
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
                  widthFactor: fraction.clamp(0, 1) * share,
                  child: DecoratedBox(
                    decoration: BoxDecoration(color: colors.info, borderRadius: radius),
                    child: const SizedBox.expand(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
