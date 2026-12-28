import 'package:material_ui/material_ui.dart';

import '../../../app/theme/game_theme_context.dart';
import '../../../l10n/generated/app_localizations.dart';

enum CalendarDayMark { plain, today, due }

class CalendarApp extends StatelessWidget {
  const CalendarApp({
    super.key,
    required this.today,
    required this.daysPerRun,
    required this.dueDays,
  });

  final int today;
  final int daysPerRun;
  final Set<int> dueDays;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    final spacing = context.gameSpacing;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(strings.calendarTitle(today, daysPerRun), style: typography.titleMedium),
        SizedBox(height: spacing.small),
        Wrap(
          spacing: spacing.extraSmall,
          runSpacing: spacing.extraSmall,
          children: [
            for (var day = 1; day <= daysPerRun; day++)
              _CalendarCell(
                day: day,
                mark: day == today
                    ? CalendarDayMark.today
                    : dueDays.contains(day)
                    ? CalendarDayMark.due
                    : CalendarDayMark.plain,
              ),
          ],
        ),
        SizedBox(height: spacing.mediumSmall),
        ExcludeSemantics(
          child: Wrap(
            spacing: spacing.medium,
            runSpacing: spacing.small,
            children: [
              _LegendItem(mark: CalendarDayMark.today, label: strings.calendarToday),
              _LegendItem(mark: CalendarDayMark.due, label: strings.calendarDue),
            ],
          ),
        ),
        SizedBox(height: spacing.small),
        Text(strings.calendarPayday(daysPerRun), style: typography.bodyMedium),
      ],
    );
  }
}

class _CalendarCell extends StatelessWidget {
  const _CalendarCell({required this.day, required this.mark});

  final int day;
  final CalendarDayMark mark;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final semanticLabel = switch (mark) {
      CalendarDayMark.plain => strings.calendarDaySemantics(day),
      CalendarDayMark.today => strings.calendarDayTodaySemantics(day),
      CalendarDayMark.due => strings.calendarDayDueSemantics(day),
    };
    final (fill, borderWidth) = switch (mark) {
      CalendarDayMark.plain => (colors.card, shapes.outlineThin),
      CalendarDayMark.today => (colors.primary, shapes.outlineThick),
      CalendarDayMark.due => (colors.accent, shapes.outlineThick),
    };
    final cellSize = context.gameSizes.calendarCell;
    return Semantics(
      label: semanticLabel,
      excludeSemantics: true,
      child: Container(
        constraints: BoxConstraints(minWidth: cellSize, minHeight: cellSize),
        decoration: BoxDecoration(
          color: fill,
          borderRadius: BorderRadius.circular(shapes.radiusSmall),
          border: Border.all(color: colors.ink, width: borderWidth),
        ),
        child: Center(
          widthFactor: 1,
          heightFactor: 1,
          child: Text('$day', style: context.gameTypography.labelMedium),
        ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.mark, required this.label});

  final CalendarDayMark mark;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final swatchSize = context.gameSizes.statusIcon;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: swatchSize,
          height: swatchSize,
          decoration: BoxDecoration(
            color: switch (mark) {
              CalendarDayMark.plain => colors.card,
              CalendarDayMark.today => colors.primary,
              CalendarDayMark.due => colors.accent,
            },
            borderRadius: BorderRadius.circular(shapes.radiusSmall),
            border: Border.all(color: colors.ink, width: shapes.outlineThick),
          ),
        ),
        SizedBox(width: context.gameSpacing.extraSmall),
        Text(label, style: context.gameTypography.labelMedium),
      ],
    );
  }
}
