import 'package:material_ui/material_ui.dart';

import '../assets/svg_assets.dart';
import '../theme/game_theme_context.dart';
import 'circle_icon_button.dart';
import 'game_svg.dart';
import 'ribbon_banner.dart';
import 'text_size_check.dart';

class ScreenHeader extends StatelessWidget {
  const ScreenHeader({
    super.key,
    required this.title,
    required this.backLabel,
    required this.onBack,
    this.trailing,
    this.tone = RibbonTone.accent,
  });

  final String title;
  final String backLabel;
  final VoidCallback onBack;
  final Widget? trailing;
  final RibbonTone tone;

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    final iconSize = Size.square(context.gameSizes.appIcon);
    final backButton = CircleIconButton(
      icon: GameSvg(assetPath: SvgAssets.back, size: iconSize),
      semanticLabel: backLabel,
      onPressed: onBack,
    );
    final ribbon = Center(
      child: RibbonBanner(text: title, tone: tone),
    );
    final trailing = this.trailing;
    final isRibbonBesideButton = trailing == null && !isTextTooLargeForRow(context);
    return Padding(
      padding: EdgeInsets.only(top: spacing.small),
      child: isRibbonBesideButton
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                backButton,
                SizedBox(width: spacing.small),
                Expanded(child: ribbon),
                SizedBox(width: spacing.small + context.gameSizes.circleButton),
              ],
            )
          : Column(
              children: [
                Row(
                  children: [
                    backButton,
                    if (trailing != null) ...[
                      SizedBox(width: spacing.small),
                      Expanded(
                        child: Align(alignment: Alignment.centerRight, child: trailing),
                      ),
                    ],
                  ],
                ),
                SizedBox(height: spacing.extraSmall),
                ribbon,
              ],
            ),
    );
  }
}
