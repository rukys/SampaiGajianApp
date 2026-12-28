import 'package:material_ui/material_ui.dart';

import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/pressable_depth.dart';
import '../../core/settings/game_settings.dart';
import '../../l10n/generated/app_localizations.dart';

class TextSizePicker extends StatelessWidget {
  const TextSizePicker({super.key, required this.selected, required this.onSelected});

  final TextSizeOption selected;
  final ValueChanged<TextSizeOption> onSelected;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final spacing = context.gameSpacing;
    return Wrap(
      spacing: spacing.small,
      runSpacing: spacing.small,
      children: [
        for (final option in TextSizeOption.values)
          ConstrainedBox(
            constraints: BoxConstraints(minHeight: context.gameSizes.touchTarget),
            child: PressableDepth(
              semanticLabel: _labelOf(option, strings),
              isSelected: option == selected,
              onPressed: () => onSelected(option),
              faceColor: option == selected ? colors.primary : colors.card,
              depthColor: colors.ink,
              depth: shapes.depthSmall,
              borderRadius: BorderRadius.circular(shapes.radiusMedium),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: spacing.medium, vertical: spacing.small),
                child: Text(_labelOf(option, strings), style: context.gameTypography.buttonLabel),
              ),
            ),
          ),
      ],
    );
  }

  String _labelOf(TextSizeOption option, AppLocalizations strings) {
    return switch (option) {
      TextSizeOption.small => strings.textSizeSmall,
      TextSizeOption.normal => strings.textSizeNormal,
      TextSizeOption.large => strings.textSizeLarge,
    };
  }
}
