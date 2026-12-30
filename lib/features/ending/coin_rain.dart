import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../app/assets/svg_assets.dart';
import '../../app/theme/game_motion.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/entrance_motion.dart';
import '../../app/widgets/game_svg.dart';

class CoinRain extends StatelessWidget {
  const CoinRain({super.key, required this.coinCount});

  static const _columnStep = 0.618;
  static const _launchStep = 0.37;
  static const _latestLaunch = 0.4;
  static const _fallShare = 1 - _latestLaunch;
  static const _swayWidth = 14.0;
  static const _swayTurns = 1.5;
  static const _spinTurns = 0.75;

  final int coinCount;

  @override
  Widget build(BuildContext context) {
    final diameter = context.gameSizes.statusIcon;
    final coin = GameSvg(assetPath: SvgAssets.money, size: Size.square(diameter));
    return IgnorePointer(
      child: ExcludeSemantics(
        child: LayoutBuilder(
          builder: (context, constraints) => EntranceMotion(
            duration: GameMotion.coinRain,
            builder: (context, share, child) => share == 1
                ? const SizedBox.expand()
                : Stack(
                    children: [
                      for (var index = 0; index < coinCount; index++)
                        _fallingCoin(index, share, constraints.biggest, diameter, coin),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  Widget _fallingCoin(int index, double share, Size area, double diameter, Widget coin) {
    final launch = (index * _launchStep) % 1 * _latestLaunch;
    final fallen = ((share - launch) / _fallShare).clamp(0.0, 1.0);
    final column = (index * _columnStep) % 1;
    final sway = math.sin((fallen * _swayTurns + column) * 2 * math.pi) * _swayWidth;
    return Positioned(
      left: column * (area.width - diameter) + sway,
      top: fallen * fallen * (area.height + 2 * diameter) - diameter,
      child: Transform.rotate(angle: (fallen + column) * _spinTurns * 2 * math.pi, child: coin),
    );
  }
}
