import 'package:material_ui/material_ui.dart';

import '../theme/game_theme_context.dart';

class LabeledAmountRow extends StatelessWidget {
  const LabeledAmountRow({super.key, required this.label, required this.amount});

  final String label;
  final String amount;

  @override
  Widget build(BuildContext context) {
    final typography = context.gameTypography;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.gameSpacing.extraSmall),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        spacing: context.gameSpacing.small,
        children: [
          Text(label, style: typography.bodyMedium),
          Text(amount, style: typography.titleMedium, textAlign: TextAlign.end),
        ],
      ),
    );
  }
}
