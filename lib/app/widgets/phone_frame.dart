import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../theme/game_motion.dart';
import '../theme/game_theme_context.dart';
import 'phone_app_tab.dart';
import 'pressable_depth.dart';

class PhoneFrame extends StatelessWidget {
  const PhoneFrame({
    super.key,
    required this.apps,
    required this.selectedIndex,
    required this.onAppSelected,
    required this.child,
  });

  final List<PhoneAppTab> apps;
  final int selectedIndex;
  final ValueChanged<int> onAppSelected;
  final Widget child;

  static const _largestTextScaleInOneRow = 1.3;
  static const _fewestTilesPerRow = 3;

  double _dockTileWidth(BuildContext context, double dockWidth) {
    final isTextLarge = MediaQuery.textScalerOf(context).scale(1) > _largestTextScaleInOneRow;
    final tilesPerRow = isTextLarge ? _fewestTilesPerRow : apps.length;
    final gaps = context.gameSpacing.extraSmall * (tilesPerRow - 1);
    return ((dockWidth - gaps) / tilesPerRow).floorToDouble();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final spacing = context.gameSpacing;
    final innerRadius = shapes.radiusPhone - shapes.phoneBezel;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.ink,
        borderRadius: BorderRadius.circular(shapes.radiusPhone),
      ),
      child: Padding(
        padding: EdgeInsets.all(shapes.phoneBezel),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(innerRadius),
          child: ColoredBox(
            color: colors.card,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: EdgeInsets.all(spacing.mediumSmall),
                  child: LayoutBuilder(
                    builder: (context, constraints) => Wrap(
                      alignment: WrapAlignment.spaceEvenly,
                      spacing: spacing.extraSmall,
                      runSpacing: spacing.small,
                      children: [
                        for (final (index, app) in apps.indexed)
                          _AppDockTile(
                            app: app,
                            isSelected: index == selectedIndex,
                            width: _dockTileWidth(context, constraints.maxWidth),
                            onPressed: () => onAppSelected(index),
                          ),
                      ],
                    ),
                  ),
                ),
                Divider(
                  height: shapes.outlineThick,
                  thickness: shapes.outlineThick,
                  color: colors.ink,
                ),
                Padding(padding: EdgeInsets.all(spacing.medium), child: child),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AppDockTile extends StatelessWidget {
  const _AppDockTile({
    required this.app,
    required this.isSelected,
    required this.width,
    required this.onPressed,
  });

  final PhoneAppTab app;
  final bool isSelected;
  final double width;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final sizes = context.gameSizes;
    final strings = AppLocalizations.of(context);
    final semanticLabel = app.badgeCount > 0
        ? strings.appWithBadge(app.label, app.badgeCount)
        : app.label;
    return SizedBox(
      width: width,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox.square(
            dimension: math.min(sizes.appTile, width),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  child: PressableDepth(
                    semanticLabel: semanticLabel,
                    isSelected: isSelected,
                    onPressed: onPressed,
                    faceColor: isSelected ? colors.primary : colors.card,
                    borderRadius: BorderRadius.circular(context.gameShapes.radiusMedium),
                    child: Center(child: app.icon),
                  ),
                ),
                if (app.badgeCount > 0)
                  Positioned(
                    top: -context.gameSpacing.small,
                    right: -context.gameSpacing.small,
                    child: _PoppingBadge(app.badgeCount),
                  ),
              ],
            ),
          ),
          SizedBox(height: context.gameSpacing.extraSmall),
          ExcludeSemantics(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(app.label, style: context.gameTypography.caption),
            ),
          ),
        ],
      ),
    );
  }
}

class _PoppingBadge extends StatelessWidget {
  const _PoppingBadge(this.count);

  final int count;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      key: ValueKey(count),
      tween: Tween(begin: 0, end: 1),
      duration: context.motionDuration(GameMotion.badgePop),
      curve: GameMotion.badgePopCurve,
      builder: (context, scale, child) => Transform.scale(scale: scale, child: child),
      child: _Badge(count),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge(this.count);

  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final badgeSize = context.gameSizes.badge;
    return ExcludeSemantics(
      child: Container(
        constraints: BoxConstraints(minWidth: badgeSize, minHeight: badgeSize),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: colors.accent,
          shape: BoxShape.circle,
          border: Border.all(color: colors.ink, width: context.gameShapes.outlineThin),
        ),
        child: Text('$count', style: context.gameTypography.labelMedium),
      ),
    );
  }
}
