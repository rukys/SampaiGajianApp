import 'package:material_ui/material_ui.dart';

import '../../core/content/ending_definition.dart';
import '../../l10n/generated/app_localizations.dart';
import '../assets/svg_assets.dart';
import '../theme/game_motion.dart';
import '../theme/game_theme_context.dart';
import 'game_svg.dart';

class StarRow extends StatefulWidget {
  const StarRow({
    super.key,
    required this.filledCount,
    this.starSize,
    this.animatesEntrance = false,
  });

  final int filledCount;
  final double? starSize;
  final bool animatesEntrance;

  @override
  State<StarRow> createState() => _StarRowState();
}

class _StarRowState extends State<StarRow> with SingleTickerProviderStateMixin {
  late final AnimationController _entrance;
  var _hasPlayedEntrance = false;

  static final _totalDuration =
      GameMotion.starAppear * maxEndingStars + GameMotion.starGap * (maxEndingStars - 1);

  @override
  void initState() {
    super.initState();
    _entrance = AnimationController(vsync: this, duration: _totalDuration, value: 1);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final shouldAnimate = widget.animatesEntrance && !MediaQuery.disableAnimationsOf(context);
    if (shouldAnimate && !_hasPlayedEntrance) {
      _hasPlayedEntrance = true;
      _entrance.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _entrance.dispose();
    super.dispose();
  }

  Animation<double> _scaleFor(int index) {
    final total = _totalDuration.inMilliseconds;
    final start = (GameMotion.starAppear + GameMotion.starGap).inMilliseconds * index;
    final end = start + GameMotion.starAppear.inMilliseconds;
    return CurvedAnimation(
      parent: _entrance,
      curve: Interval(start / total, end / total, curve: GameMotion.starAppearCurve),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sizes = context.gameSizes;
    final colors = context.gameColors;
    final baseSize = widget.starSize ?? sizes.star;
    const centerIndex = maxEndingStars ~/ 2;
    return Semantics(
      container: true,
      label: AppLocalizations.of(context).starsOutOf(widget.filledCount, maxEndingStars),
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var index = 0; index < maxEndingStars; index++)
            ScaleTransition(
              scale: _scaleFor(index),
              child: GameSvg(
                assetPath: SvgAssets.star,
                size: Size.square(
                  index == centerIndex ? baseSize * sizes.starCenterScale : baseSize,
                ),
                currentColor: index < widget.filledCount ? colors.primary : colors.starEmpty,
              ),
            ),
        ],
      ),
    );
  }
}
