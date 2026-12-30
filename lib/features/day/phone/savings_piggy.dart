import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../app/assets/svg_assets.dart';
import '../../../app/theme/game_motion.dart';
import '../../../app/theme/game_theme_context.dart';
import '../../../app/widgets/game_svg.dart';
import '../../../app/widgets/triggered_motion.dart';

class SavingsPiggy extends StatefulWidget {
  const SavingsPiggy({super.key, required this.savedRupiah});

  final int savedRupiah;

  @override
  State<SavingsPiggy> createState() => _SavingsPiggyState();
}

class _SavingsPiggyState extends State<SavingsPiggy> {
  static const _coinCount = 3;
  static const _coinGap = 0.2;
  static const _coinFall = 1 - _coinGap * (_coinCount - 1);
  static const _coinSizeShare = 0.42;
  static const _fallHeightShare = 0.9;
  static const _swallowedFrom = 0.8;
  static const _deepestSquash = 0.14;

  var _depositCount = 0;

  @override
  void didUpdateWidget(SavingsPiggy oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.savedRupiah > oldWidget.savedRupiah) {
      _depositCount++;
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = context.gameSizes.piggyBank;
    final coinSize = size * _coinSizeShare;
    final coin = GameSvg(assetPath: SvgAssets.money, size: Size.square(coinSize));
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: size,
        child: TriggeredMotion(
          trigger: _depositCount,
          duration: GameMotion.savingsDrop,
          builder: (context, share, child) => Stack(
            clipBehavior: Clip.none,
            children: [
              Transform.scale(
                scaleY: 1 - _squashAt(share),
                scaleX: 1 + _squashAt(share) / 2,
                alignment: Alignment.bottomCenter,
                child: child,
              ),
              for (var index = 0; index < _coinCount; index++)
                if (_fallenAt(share, index) case final fallen when fallen > 0 && fallen < 1)
                  Positioned(
                    left: (size - coinSize) / 2,
                    top: -size * _fallHeightShare * (1 - fallen * fallen),
                    child: Opacity(
                      opacity: ((1 - fallen) / (1 - _swallowedFrom)).clamp(0, 1),
                      child: coin,
                    ),
                  ),
            ],
          ),
          child: GameSvg(assetPath: SvgAssets.piggyBank, size: Size.square(size)),
        ),
      ),
    );
  }

  static double _fallenAt(double share, int coinIndex) {
    return ((share - coinIndex * _coinGap) / _coinFall).clamp(0.0, 1.0);
  }

  static double _squashAt(double share) {
    final firstLanding = _coinFall * _swallowedFrom;
    if (share <= firstLanding || share >= 1) {
      return 0;
    }
    final turn = (share - firstLanding) / (1 - firstLanding) * _coinCount;
    return math.sin(turn * math.pi).abs() * _deepestSquash;
  }
}
