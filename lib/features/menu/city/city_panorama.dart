import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/assets/svg_assets.dart';
import '../../../app/theme/game_theme_context.dart';
import '../../../app/widgets/game_svg.dart';
import 'city_block.dart';
import 'city_life.dart';
import 'city_resident.dart';
import 'driving_angkot.dart';

class CityPanorama extends StatelessWidget {
  const CityPanorama({super.key, this.life});

  static const _blockUnits = 360.0;
  static const _seamCover = 1.0;
  static const _stillSeconds = AlwaysStoppedAnimation<double>(0);

  final CityLife? life;

  @override
  Widget build(BuildContext context) {
    final sizes = context.gameSizes;
    final life = this.life;
    final ValueListenable<double> seconds = life?.seconds ?? _stillSeconds;
    return ExcludeSemantics(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final blockCount = (width / sizes.panoramaWidth)
              .round()
              .clamp(1, double.maxFinite)
              .toInt();
          final blockSize = Size(
            width / blockCount,
            width / blockCount / sizes.eventIllustrationAspect,
          );
          final unit = blockSize.width / _blockUnits;
          final backdropWidth = blockSize.width.ceilToDouble() + _seamCover;
          final backdropSize = Size(backdropWidth, backdropWidth / sizes.eventIllustrationAspect);
          return SizedBox(
            width: width,
            height: blockSize.height,
            child: Stack(
              children: [
                Positioned.fill(
                  child: RepaintBoundary(
                    child: Stack(
                      children: [
                        for (var index = 0; index < blockCount; index++)
                          Positioned(
                            left: (index * blockSize.width).roundToDouble(),
                            top: 0,
                            child: GameSvg(assetPath: SvgAssets.cityPanorama, size: backdropSize),
                          ),
                      ],
                    ),
                  ),
                ),
                for (var index = 0; index < blockCount; index++)
                  Positioned(
                    left: index * blockSize.width,
                    top: 0,
                    width: blockSize.width,
                    height: blockSize.height,
                    child: CityBlock(unit: unit, seconds: seconds, isTouchable: life != null),
                  ),
                if (life?.residentPortrait case final portrait?)
                  Positioned(
                    left: (blockCount - 1) ~/ 2 * blockSize.width,
                    top: 0,
                    width: blockSize.width,
                    height: blockSize.height,
                    child: CityResident(portrait: portrait, unit: unit, seconds: seconds),
                  ),
                DrivingAngkot(
                  unit: unit,
                  roadWidth: width,
                  seconds: seconds,
                  onTouched: life?.onHornHonked,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
