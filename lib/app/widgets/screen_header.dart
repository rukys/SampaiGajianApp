import 'package:material_ui/material_ui.dart';

import '../assets/svg_assets.dart';
import '../theme/game_theme_context.dart';
import 'circle_icon_button.dart';
import 'game_svg.dart';
import 'ribbon_banner.dart';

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
    return Padding(
      padding: EdgeInsets.only(top: spacing.small),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleIconButton(
            icon: GameSvg(assetPath: SvgAssets.back, size: iconSize),
            semanticLabel: backLabel,
            onPressed: onBack,
          ),
          SizedBox(width: spacing.small),
          Expanded(
            child: Center(
              child: RibbonBanner(text: title, tone: tone),
            ),
          ),
          SizedBox(width: spacing.small),
          if (trailing case final trailing?)
            Flexible(child: trailing)
          else
            SizedBox(width: context.gameSizes.circleButton),
        ],
      ),
    );
  }
}
