import 'package:material_ui/material_ui.dart';

import '../../app/assets/svg_assets.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/game_svg.dart';

class CityPanorama extends StatelessWidget {
  const CityPanorama({super.key});

  @override
  Widget build(BuildContext context) {
    final sizes = context.gameSizes;
    return ExcludeSemantics(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final tileCount = (width / sizes.panoramaWidth)
              .round()
              .clamp(1, double.maxFinite)
              .toInt();
          final tileWidth = width / tileCount;
          final tileSize = Size(tileWidth, tileWidth / sizes.eventIllustrationAspect);
          return Row(
            children: [
              for (var index = 0; index < tileCount; index++)
                GameSvg(assetPath: SvgAssets.cityPanorama, size: tileSize),
            ],
          );
        },
      ),
    );
  }
}
