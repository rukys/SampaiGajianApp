import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../theme/game_motion.dart';
import '../theme/game_theme_context.dart';
import 'progress_track.dart';
import 'triggered_motion.dart';

class StatBar extends StatelessWidget {
  const StatBar({
    super.key,
    required this.label,
    required this.value,
    required this.maxValue,
    required this.fillColor,
    this.icon,
  });

  final String label;
  final int value;
  final int maxValue;
  final Color fillColor;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    final typography = context.gameTypography;
    final fraction = maxValue <= 0 ? 0.0 : (value / maxValue).clamp(0.0, 1.0);
    return Semantics(
      container: true,
      label: AppLocalizations.of(context).statOutOf(label, value, maxValue),
      excludeSemantics: true,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: spacing.extraSmall),
        child: Row(
          children: [
            if (icon case final icon?) ...[
              _PulsingIcon(value: value, icon: icon),
              SizedBox(width: spacing.small),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text(label, style: typography.labelMedium)),
                      Text('$value', style: typography.labelMedium),
                    ],
                  ),
                  SizedBox(height: spacing.extraSmall),
                  ProgressTrack(fraction: fraction, fillColor: fillColor),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PulsingIcon extends StatelessWidget {
  const _PulsingIcon({required this.value, required this.icon});

  static const _growth = 0.35;

  final int value;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return TriggeredMotion(
      trigger: value,
      duration: GameMotion.statIconPulse,
      builder: (context, share, child) =>
          Transform.scale(scale: 1 + _growth * math.sin(share * math.pi), child: child),
      child: icon,
    );
  }
}
