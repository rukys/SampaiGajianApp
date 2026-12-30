import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/assets/svg_assets.dart';
import '../../../app/theme/game_motion.dart';
import '../../../app/theme/game_theme_context.dart';
import '../../../app/widgets/game_svg.dart';
import 'city_toy.dart';
import 'puff_painter.dart';

class CityBlock extends StatelessWidget {
  const CityBlock({
    super.key,
    required this.unit,
    required this.seconds,
    required this.isTouchable,
  });

  static const _towerTopLeft = Offset(72, 46);
  static const _towerSize = 142.0;
  static const _cartTopLeft = Offset(8, 98);
  static const _cartSize = 104.0;

  final double unit;
  final ValueListenable<double> seconds;
  final bool isTouchable;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(
          child: _FactorySmoke(unit: unit, seconds: seconds),
        ),
        Positioned(
          left: _towerTopLeft.dx * unit,
          top: _towerTopLeft.dy * unit,
          child: _WaterTower(size: _towerSize * unit, isTouchable: isTouchable),
        ),
        Positioned(
          left: _cartTopLeft.dx * unit,
          top: _cartTopLeft.dy * unit,
          child: _BaksoCart(size: _cartSize * unit, isTouchable: isTouchable),
        ),
      ],
    );
  }
}

class _FactorySmoke extends StatelessWidget {
  const _FactorySmoke({required this.unit, required this.seconds});

  static const _chimneyTops = [Offset(310, 58), Offset(339, 80)];
  static const _puffsPerChimney = 3;
  static const _riseUnits = 48.0;

  final double unit;
  final ValueListenable<double> seconds;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Stack(
        fit: StackFit.expand,
        children: [
          for (final (chimneyIndex, top) in _chimneyTops.indexed)
            CustomPaint(
              painter: PuffPainter(
                origin: top * unit,
                rise: _riseUnits * unit,
                color: context.gameColors.card,
                shares: () => _sharesAt(seconds.value, chimneyIndex),
                repaint: seconds,
              ),
            ),
        ],
      ),
    );
  }

  static List<double> _sharesAt(double seconds, int chimneyIndex) {
    const puffCount = _puffsPerChimney;
    final startShift = (chimneyIndex + 1) / (puffCount * (_chimneyTops.length + 1));
    final turns = seconds / GameMotion.smokePuff.inSeconds + startShift;
    return [for (var index = 0; index < puffCount; index++) (turns + index / puffCount) % 1];
  }
}

class _WaterTower extends StatelessWidget {
  const _WaterTower({required this.size, required this.isTouchable});

  static const _swingCount = 3;
  static const _largestLean = math.pi / 45;

  final double size;
  final bool isTouchable;

  @override
  Widget build(BuildContext context) {
    return CityToy(
      size: size,
      isTouchable: isTouchable,
      duration: GameMotion.towerWobble,
      motion: (context, share, child) => Transform.rotate(
        angle: fadingSwing(share, swingCount: _swingCount) * _largestLean,
        alignment: Alignment.bottomCenter,
        child: child,
      ),
      child: GameSvg(assetPath: SvgAssets.waterTower, size: Size.square(size)),
    );
  }
}

class _BaksoCart extends StatelessWidget {
  const _BaksoCart({required this.size, required this.isTouchable});

  static const _steamOriginShare = Offset(0.45, 0.06);
  static const _steamRiseShare = 0.5;
  static const _puffCount = 4;
  static const _puffGap = 0.15;
  static const _puffLife = 1 - _puffGap * (_puffCount - 1);
  static const _swingCount = 4;
  static const _largestLean = math.pi / 90;

  final double size;
  final bool isTouchable;

  @override
  Widget build(BuildContext context) {
    return CityToy(
      size: size,
      isTouchable: isTouchable,
      duration: GameMotion.cartSteam,
      motion: (context, share, child) => CustomPaint(
        foregroundPainter: PuffPainter(
          origin: _steamOriginShare * size,
          rise: size * _steamRiseShare,
          color: context.gameColors.card,
          shares: () => [
            for (var index = 0; index < _puffCount; index++) (share - index * _puffGap) / _puffLife,
          ],
        ),
        child: Transform.rotate(
          angle: fadingSwing(share, swingCount: _swingCount) * _largestLean,
          alignment: Alignment.bottomCenter,
          child: child,
        ),
      ),
      child: GameSvg(assetPath: SvgAssets.baksoCart, size: Size.square(size)),
    );
  }
}
