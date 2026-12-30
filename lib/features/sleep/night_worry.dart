import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../app/assets/svg_assets.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/game_card.dart';
import '../../app/widgets/game_svg.dart';

class NightWorry extends StatelessWidget {
  const NightWorry({
    super.key,
    required this.text,
    required this.hasBill,
    required this.nightShare,
  });

  static const _litFrom = 0.08;
  static const _litShare = 0.08;
  static const _buzzUntil = 0.3;
  static const _buzzCount = 10;
  static const _buzzWidth = 5.0;

  final String text;
  final bool hasBill;
  final double nightShare;

  @override
  Widget build(BuildContext context) {
    final appearance = ((nightShare - _litFrom) / _litShare).clamp(0.0, 1.0);
    final buzzShare = ((nightShare - _litFrom) / (_buzzUntil - _litFrom)).clamp(0.0, 1.0);
    final buzz = hasBill ? math.sin(buzzShare * _buzzCount * 2 * math.pi) * _buzzWidth : 0.0;
    return Opacity(
      opacity: appearance,
      child: Transform.translate(
        offset: Offset(buzz, 0),
        child: SizedBox(
          width: context.gameSizes.sleepReminderWidth,
          child: GameCard(
            color: context.gameColors.sheet,
            child: Row(
              children: [
                if (hasBill) ...[
                  GameSvg(
                    assetPath: SvgAssets.notifications,
                    size: Size.square(context.gameSizes.appIcon),
                  ),
                  SizedBox(width: context.gameSpacing.small),
                ],
                Expanded(
                  child: Text(
                    text,
                    style: context.gameTypography.bodyMedium,
                    textAlign: hasBill ? TextAlign.start : TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
