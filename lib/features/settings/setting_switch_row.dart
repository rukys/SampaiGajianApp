import 'package:material_ui/material_ui.dart';

import '../../app/theme/game_theme_context.dart';

class SettingSwitchRow extends StatelessWidget {
  const SettingSwitchRow({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.description,
  });

  final String label;
  final String? description;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final typography = context.gameTypography;
    final description = this.description;
    return MergeSemantics(
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: context.gameSizes.touchTarget),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: typography.titleMedium),
                  if (description != null) Text(description, style: typography.caption),
                ],
              ),
            ),
            Switch(
              value: value,
              onChanged: onChanged,
              thumbColor: WidgetStatePropertyAll(colors.ink),
              trackColor: WidgetStateProperty.resolveWith(
                (states) => states.contains(WidgetState.selected) ? colors.good : colors.sheet,
              ),
              trackOutlineColor: WidgetStatePropertyAll(colors.ink),
            ),
          ],
        ),
      ),
    );
  }
}
