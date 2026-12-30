import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/assets/svg_assets.dart';
import '../../../app/theme/game_motion.dart';
import '../../../app/widgets/game_svg.dart';
import 'city_toy.dart';

class CityResident extends StatelessWidget {
  const CityResident({
    super.key,
    required this.portrait,
    required this.unit,
    required this.seconds,
  });

  static const _topLeft = Offset(168, 82);
  static const _sizeUnits = 122.0;
  static const _breathShare = 0.012;
  static const _hopCount = 2;
  static const _hopUnits = 14.0;

  final String portrait;
  final double unit;
  final ValueListenable<double> seconds;

  @override
  Widget build(BuildContext context) {
    final size = _sizeUnits * unit;
    return Stack(
      children: [
        Positioned(
          left: _topLeft.dx * unit,
          top: _topLeft.dy * unit,
          child: CityToy(
            size: size,
            duration: GameMotion.characterReaction,
            motion: (context, share, child) => Transform.translate(
              offset: Offset(0, -fadingHop(share, hopCount: _hopCount) * _hopUnits * unit),
              child: child,
            ),
            child: ValueListenableBuilder(
              valueListenable: seconds,
              builder: (context, now, child) => Transform.scale(
                scaleY:
                    1 + _breathShare * math.sin(now / GameMotion.breath.inSeconds * 2 * math.pi),
                alignment: Alignment.bottomCenter,
                child: child,
              ),
              child: GameSvg(assetPath: SvgAssets.illustration(portrait), size: Size.square(size)),
            ),
          ),
        ),
      ],
    );
  }
}
