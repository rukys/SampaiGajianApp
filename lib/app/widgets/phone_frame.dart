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
                  child: Wrap(
                    alignment: WrapAlignment.spaceEvenly,
                    spacing: spacing.small,
                    runSpacing: spacing.small,
                    children: [
                      for (final (index, app) in apps.indexed)
                        _AppDockTile(
                          app: app,
                          isSelected: index == selectedIndex,
                          onPressed: () => onAppSelected(index),
                        ),
                    ],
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
  const _AppDockTile({required this.app, required this.isSelected, required this.onPressed});

  final PhoneAppTab app;
  final bool isSelected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final sizes = context.gameSizes;
    final strings = AppLocalizations.of(context);
    final semanticLabel = app.badgeCount > 0
        ? strings.appWithBadge(app.label, app.badgeCount)
        : app.label;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox.square(
          dimension: sizes.appTile,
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
        ExcludeSemantics(child: Text(app.label, style: context.gameTypography.caption)),
      ],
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
