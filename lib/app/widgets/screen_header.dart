import 'package:material_ui/material_ui.dart';

import '../theme/game_theme_context.dart';

class ScreenHeader extends StatelessWidget {
  const ScreenHeader({
    super.key,
    required this.title,
    required this.backLabel,
    required this.onBack,
    this.trailing,
  });

  final String title;
  final String backLabel;
  final VoidCallback onBack;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    return Padding(
      padding: EdgeInsets.only(top: spacing.small),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        alignment: WrapAlignment.spaceBetween,
        spacing: spacing.small,
        runSpacing: spacing.small,
        children: [
          OutlinedButton(onPressed: onBack, child: Text(backLabel)),
          Text(title, style: context.gameTypography.titleLarge),
          ?trailing,
        ],
      ),
    );
  }
}
