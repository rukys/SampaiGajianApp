import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/assets/svg_assets.dart';
import '../../../app/theme/game_motion.dart';
import '../../../app/widgets/game_svg.dart';
import 'city_toy.dart';

const angkotUnits = 122.0;
const _angkotStartUnits = 222.0;
const _roadsideGapUnits = 160.0;

double angkotLeftAt(double seconds, {required double roadUnits}) {
  final lapUnits = roadUnits + angkotUnits + _roadsideGapUnits;
  final travelled = _angkotStartUnits + angkotUnits + seconds * GameMotion.angkotUnitsPerSecond;
  return travelled % lapUnits - angkotUnits;
}

class DrivingAngkot extends StatelessWidget {
  const DrivingAngkot({
    super.key,
    required this.unit,
    required this.roadWidth,
    required this.seconds,
    this.onTouched,
  });

  static const _topUnits = 128.0;
  static const _wheelCenters = [Offset(0.2375, 0.7138), Offset(0.745, 0.7138)];
  static const _wheelDiameterShare = 0.244;
  static const _wheelRadiusUnits = angkotUnits * _wheelDiameterShare / 2;
  static const _bouncesPerSecond = 1.6;
  static const _bounceUnits = 1.1;
  static const _hopCount = 2;
  static const _hopUnits = 12.0;

  final double unit;
  final double roadWidth;
  final ValueListenable<double> seconds;
  final VoidCallback? onTouched;

  @override
  Widget build(BuildContext context) {
    final size = angkotUnits * unit;
    final body = GameSvg(assetPath: SvgAssets.angkotBody, size: Size.square(size));
    return Positioned(
      left: 0,
      top: _topUnits * unit,
      child: ValueListenableBuilder(
        valueListenable: seconds,
        builder: (context, now, child) => Transform.translate(
          offset: Offset(angkotLeftAt(now, roadUnits: roadWidth / unit) * unit, 0),
          child: child,
        ),
        child: CityToy(
          size: size,
          isTouchable: onTouched != null,
          onTouched: onTouched,
          duration: GameMotion.angkotHop,
          motion: (context, share, child) => Transform.translate(
            offset: Offset(0, -fadingHop(share, hopCount: _hopCount) * _hopUnits * unit),
            child: child,
          ),
          child: Stack(
            children: [
              ValueListenableBuilder(
                valueListenable: seconds,
                builder: (context, now, child) => Transform.translate(
                  offset: Offset(
                    0,
                    math.sin(now * _bouncesPerSecond * 2 * math.pi) * _bounceUnits * unit,
                  ),
                  child: child,
                ),
                child: body,
              ),
              for (final center in _wheelCenters)
                Positioned.fromRect(
                  rect: Rect.fromCircle(
                    center: center * size,
                    radius: size * _wheelDiameterShare / 2,
                  ),
                  child: _TurningWheel(
                    diameter: size * _wheelDiameterShare,
                    radiansPerSecond: GameMotion.angkotUnitsPerSecond / _wheelRadiusUnits,
                    seconds: seconds,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TurningWheel extends StatelessWidget {
  const _TurningWheel({
    required this.diameter,
    required this.radiansPerSecond,
    required this.seconds,
  });

  final double diameter;
  final double radiansPerSecond;
  final ValueListenable<double> seconds;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: seconds,
      builder: (context, now, child) =>
          Transform.rotate(angle: now * radiansPerSecond, child: child),
      child: GameSvg(assetPath: SvgAssets.angkotWheel, size: Size.square(diameter)),
    );
  }
}
