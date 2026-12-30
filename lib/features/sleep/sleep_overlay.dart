import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/game_card.dart';
import '../../app/widgets/ribbon_banner.dart';
import '../../l10n/generated/app_localizations.dart';
import 'iris_clipper.dart';
import 'night_sky.dart';
import 'night_worry.dart';
import 'sleep_clock.dart';
import 'sleep_timeline.dart';

class SleepOverlay extends StatelessWidget {
  const SleepOverlay({
    super.key,
    required this.progress,
    required this.irisCenter,
    required this.dayBeforeSleep,
    required this.daysPerRun,
    required this.isPayday,
    required this.onSkip,
    this.isRestless = false,
    this.billReminder,
  });

  final Animation<double> progress;
  final Offset? irisCenter;
  final int dayBeforeSleep;
  final int daysPerRun;
  final bool isPayday;
  final VoidCallback onSkip;
  final bool isRestless;
  final String? billReminder;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final nextDay = dayBeforeSleep + 1;
    final nextDayTitle = isPayday ? strings.sleepPayday : strings.sleepDay(nextDay);
    final countdown = isPayday
        ? strings.sleepAllDaysPassed(daysPerRun)
        : strings.sleepDaysUntilPayday(daysPerRun - nextDay + 1);
    final worry = billReminder ?? (isRestless ? strings.sleepRestless : null);
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.enter): onSkip,
        const SingleActivator(LogicalKeyboardKey.space): onSkip,
        const SingleActivator(LogicalKeyboardKey.escape): onSkip,
      },
      child: Focus(
        autofocus: true,
        child: Semantics(
          container: true,
          liveRegion: true,
          button: true,
          label: [nextDayTitle, countdown, ?worry, strings.sleepSkip].join('. '),
          onTap: onSkip,
          excludeSemantics: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onSkip,
            child: AnimatedBuilder(
              animation: progress,
              builder: (context, child) => ClipPath(
                clipper: IrisClipper(
                  center: irisCenter,
                  closingShare: SleepTimeline.closingShareAt(progress.value),
                  openingShare: SleepTimeline.openingShareAt(progress.value),
                ),
                child: Material(
                  type: MaterialType.transparency,
                  child: _SleepScene(
                    nightShare: SleepTimeline.nightShareAt(progress.value),
                    dayBeforeTitle: strings.sleepDay(dayBeforeSleep),
                    nextDayTitle: nextDayTitle,
                    countdown: countdown,
                    worry: worry,
                    hasBill: billReminder != null,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SleepScene extends StatelessWidget {
  const _SleepScene({
    required this.nightShare,
    required this.dayBeforeTitle,
    required this.nextDayTitle,
    required this.countdown,
    required this.worry,
    required this.hasBill,
  });

  static const _appearedAt = 0.08;
  static const _dayChangesAt = 0.5;
  static const _dayPopShare = 0.2;
  static const _dayPopScale = 0.25;
  static const _clockTossCount = 6;
  static const _largestToss = 0.12;

  final double nightShare;
  final String dayBeforeTitle;
  final String nextDayTitle;
  final String countdown;
  final String? worry;
  final bool hasBill;

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    final typography = context.gameTypography;
    final hasDayChanged = nightShare >= _dayChangesAt;
    final popShare = ((nightShare - _dayChangesAt) / _dayPopShare).clamp(0.0, 1.0);
    final titleScale = hasDayChanged ? 1 + _dayPopScale * (1 - popShare) : 1.0;
    return NightSky(
      nightShare: nightShare,
      child: Opacity(
        opacity: (nightShare / _appearedAt).clamp(0.0, 1.0),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(spacing.screenEdgePhone),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Transform.rotate(
                    angle: worry == null ? 0 : _tossAt(nightShare),
                    child: SleepClock(nightShare: nightShare),
                  ),
                  SizedBox(height: spacing.medium),
                  Transform.scale(
                    scale: titleScale,
                    child: RibbonBanner(
                      text: hasDayChanged ? nextDayTitle : dayBeforeTitle,
                      size: RibbonSize.display,
                    ),
                  ),
                  SizedBox(height: spacing.medium),
                  Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      if (worry case final worry?)
                        Visibility.maintain(
                          visible: !hasDayChanged,
                          child: NightWorry(text: worry, hasBill: hasBill, nightShare: nightShare),
                        ),
                      Visibility.maintain(
                        visible: hasDayChanged,
                        child: GameCard(
                          child: Column(
                            children: [
                              Text(countdown, style: typography.titleMedium),
                              Text(
                                AppLocalizations.of(context).sleepSkip,
                                style: typography.caption.copyWith(
                                  color: context.gameColors.mutedText,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  static double _tossAt(double nightShare) {
    final calmingShare = (1 - nightShare / _dayChangesAt).clamp(0.0, 1.0);
    return math.sin(nightShare / _dayChangesAt * _clockTossCount * math.pi) *
        _largestToss *
        calmingShare;
  }
}
