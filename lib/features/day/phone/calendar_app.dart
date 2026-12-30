import 'package:material_ui/material_ui.dart';

import '../../../app/theme/game_motion.dart';
import '../../../app/theme/game_theme_context.dart';
import '../../../app/widgets/entrance_motion.dart';
import '../../../app/widgets/marker_cross.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'upcoming_plans.dart';

enum CalendarDayMark { plain, passed, today, due, planned }

class CalendarApp extends StatelessWidget {
  const CalendarApp({
    super.key,
    required this.today,
    required this.daysPerRun,
    required this.dueDays,
    this.upcomingPlans = const [],
    this.isCrossingYesterday = false,
    this.isCovered = false,
    this.onYesterdayCrossed,
  });

  final int today;
  final int daysPerRun;
  final Set<int> dueDays;
  final List<UpcomingPlan> upcomingPlans;
  final bool isCrossingYesterday;
  final bool isCovered;
  final VoidCallback? onYesterdayCrossed;

  CalendarDayMark _markOf(int day) {
    if (day == today) {
      return CalendarDayMark.today;
    }
    if (dueDays.contains(day)) {
      return CalendarDayMark.due;
    }
    if (upcomingPlans.any((plan) => plan.day == day)) {
      return CalendarDayMark.planned;
    }
    return day < today ? CalendarDayMark.passed : CalendarDayMark.plain;
  }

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
        LayoutBuilder(
          builder: (context, constraints) {
            const gapsPerWeek = DateTime.daysPerWeek - 1;
            final gridWidth = constraints.maxWidth - gapsPerWeek * spacing.extraSmall;
            final cellWidth = (gridWidth / DateTime.daysPerWeek).floorToDouble();
            return Wrap(
              spacing: spacing.extraSmall,
              runSpacing: spacing.extraSmall,
              children: [
                for (var day = 1; day <= daysPerRun; day++)
                  _CalendarCell(
                    day: day,
                    width: cellWidth,
                    mark: _markOf(day),
                    isBeingCrossed: isCrossingYesterday && day == today - 1,
                    isCovered: isCovered,
                    onCrossed: onYesterdayCrossed,
                  ),
              ],
            );
          },
        ),
        SizedBox(height: spacing.mediumSmall),
        ExcludeSemantics(
          child: Wrap(
            spacing: spacing.medium,
            runSpacing: spacing.small,
            children: [
              _LegendItem(mark: CalendarDayMark.today, label: strings.calendarToday),
              _LegendItem(mark: CalendarDayMark.passed, label: strings.calendarPassed),
              _LegendItem(mark: CalendarDayMark.due, label: strings.calendarDue),
              if (upcomingPlans.isNotEmpty)
                _LegendItem(mark: CalendarDayMark.planned, label: strings.calendarPlanned),
            ],
          ),
        ),
        if (upcomingPlans.isNotEmpty) ...[
          SizedBox(height: spacing.mediumSmall),
          Text(strings.calendarUpcomingTitle, style: typography.titleMedium),
          for (final plan in upcomingPlans)
            Text(strings.calendarUpcomingRow(plan.day, plan.note), style: typography.bodyMedium),
        ],
        SizedBox(height: spacing.small),
        Text(strings.calendarPayday(daysPerRun), style: typography.bodyMedium),
      ],
    );
  }
}

class _CalendarCell extends StatelessWidget {
  const _CalendarCell({
    required this.day,
    required this.width,
    required this.mark,
    required this.isBeingCrossed,
    required this.isCovered,
    required this.onCrossed,
  });

  final int day;
  final double width;
  final CalendarDayMark mark;
  final bool isBeingCrossed;
  final bool isCovered;
  final VoidCallback? onCrossed;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final semanticLabel = switch (mark) {
      CalendarDayMark.plain => strings.calendarDaySemantics(day),
      CalendarDayMark.passed => strings.calendarDayPassedSemantics(day),
      CalendarDayMark.today => strings.calendarDayTodaySemantics(day),
      CalendarDayMark.due => strings.calendarDayDueSemantics(day),
      CalendarDayMark.planned => strings.calendarDayPlannedSemantics(day),
    };
    return Semantics(
      label: semanticLabel,
      excludeSemantics: true,
      child: _MarkedBox(
        mark: mark,
        width: width,
        height: context.gameSizes.calendarCell,
        child: _numberWithCross(Text('$day', style: context.gameTypography.labelMedium)),
      ),
    );
  }

  Widget _numberWithCross(Widget number) {
    if (mark != CalendarDayMark.passed) {
      return FittedBox(fit: BoxFit.scaleDown, child: number);
    }
    if (!isBeingCrossed) {
      return MarkerCross(drawnShare: 1, child: number);
    }
    return EntranceMotion(
      duration: GameMotion.dayCrossed,
      delay: GameMotion.phoneAppSwitch,
      curve: GameMotion.dayCrossedCurve,
      isReady: !isCovered,
      onFinished: onCrossed,
      builder: (context, share, child) => MarkerCross(drawnShare: share, child: number),
    );
  }
}

class _MarkedBox extends StatelessWidget {
  const _MarkedBox({required this.mark, required this.width, required this.height, this.child});

  final CalendarDayMark mark;
  final double width;
  final double height;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final (fill, borderWidth) = switch (mark) {
      CalendarDayMark.plain => (colors.card, shapes.outlineThin),
      CalendarDayMark.passed => (colors.sheet, shapes.outlineThin),
      CalendarDayMark.today => (colors.primary, shapes.outlineThick),
      CalendarDayMark.due => (colors.accent, shapes.outlineThick),
      CalendarDayMark.planned => (colors.good, shapes.outlineThick),
    };
    return Container(
      width: width,
      height: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(shapes.radiusSmall),
        border: Border.all(color: colors.ink, width: borderWidth),
      ),
      child: child,
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.mark, required this.label});

  final CalendarDayMark mark;
  final String label;

  @override
  Widget build(BuildContext context) {
    final swatchSize = context.gameSizes.statusIcon;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _MarkedBox(
          mark: mark,
          width: swatchSize,
          height: swatchSize,
          child: mark == CalendarDayMark.passed ? const MarkerCross(drawnShare: 1) : null,
        ),
        SizedBox(width: context.gameSpacing.extraSmall),
        Text(label, style: context.gameTypography.labelMedium),
      ],
    );
  }
}
