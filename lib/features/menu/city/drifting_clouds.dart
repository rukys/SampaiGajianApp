import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/assets/svg_assets.dart';
import '../../../app/theme/game_motion.dart';
import '../../../app/theme/game_theme_context.dart';
import '../../../app/widgets/game_svg.dart';

typedef _Cloud = ({double startShare, double heightShare, double scale, double pace});

class DriftingClouds extends StatelessWidget {
  const DriftingClouds({super.key, required this.seconds});

  static const List<_Cloud> _clouds = [
    (startShare: 0.12, heightShare: 0.02, scale: 0.8, pace: 0.7),
    (startShare: 0.78, heightShare: 0.27, scale: 1, pace: 1),
    (startShare: 0.2, heightShare: 0.33, scale: 1.15, pace: 1.2),
  ];

  final ValueListenable<double> seconds;

  @override
  Widget build(BuildContext context) {
    final cloudWidth = context.gameSizes.cloud;
    return ExcludeSemantics(
      child: LayoutBuilder(
        builder: (context, constraints) => Stack(
          children: [
            for (final cloud in _clouds)
              Positioned(
                left: 0,
                top: constraints.maxHeight * cloud.heightShare,
                child: ValueListenableBuilder(
                  valueListenable: seconds,
                  builder: (context, now, child) => Transform.translate(
                    offset: Offset(
                      _leftAt(
                        now,
                        cloud: cloud,
                        skyWidth: constraints.maxWidth,
                        cloudWidth: cloudWidth * cloud.scale,
                      ),
                      0,
                    ),
                    child: child,
                  ),
                  child: GameSvg(
                    assetPath: SvgAssets.cloud,
                    size: Size.square(cloudWidth * cloud.scale),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  static double _leftAt(
    double seconds, {
    required _Cloud cloud,
    required double skyWidth,
    required double cloudWidth,
  }) {
    final lapWidth = skyWidth + cloudWidth;
    final travelled =
        cloud.startShare * lapWidth +
        seconds * GameMotion.cloudWidthsPerSecond * cloudWidth * cloud.pace;
    return travelled % lapWidth - cloudWidth;
  }
}
