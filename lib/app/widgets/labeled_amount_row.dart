import 'package:material_ui/material_ui.dart';

import '../theme/game_theme_context.dart';
import 'game_svg.dart';

class LabeledAmountRow extends StatelessWidget {
  const LabeledAmountRow({
    super.key,
    required this.label,
    required this.amount,
    this.iconPath,
    this.isTotal = false,
  });

  final String label;
  final String amount;
  final String? iconPath;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    final typography = context.gameTypography;
    final row = Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: context.gameSpacing.small,
      children: [
        Text(label, style: isTotal ? typography.titleMedium : typography.bodyMedium),
        Text(
          amount,
          style: isTotal ? typography.titleLarge : typography.titleMedium,
          textAlign: TextAlign.end,
        ),
      ],
    );
    final iconPath = this.iconPath;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.gameSpacing.extraSmall),
      child: iconPath == null
          ? row
          : Row(
              children: [
                GameSvg(assetPath: iconPath, size: Size.square(context.gameSizes.statusIcon)),
                SizedBox(width: context.gameSpacing.small),
                Expanded(child: row),
              ],
            ),
    );
  }
}
