import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/route_paths.dart';
import '../../app/widgets/content_gate.dart';
import '../../app/widgets/game_feedback_scope.dart';
import '../../app/widgets/shaker.dart';
import '../../core/content/day_phase.dart';
import '../../core/engine/personal_goal_rules.dart';
import '../../core/engine/player_action.dart';
import '../../core/engine/run_log_entry.dart';
import '../../core/session/active_run.dart';
import '../../core/session/loaded_content.dart';
import '../../core/session/run_session.dart';
import '../../core/platform/sound_service.dart';
import '../../core/session/session_providers.dart';
import '../../core/settings/settings_providers.dart';
import '../../l10n/generated/app_localizations.dart';
import '../ending/ending_view.dart';
import '../sleep/sleep_transition.dart';
import 'day_view.dart';
import 'goal_celebration.dart';
import 'phone/notifications_app.dart';
import 'step_sound.dart';
import 'strong_moment.dart';

class PlayScreen extends StatelessWidget {
  const PlayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentGate(builder: (context, content) => _PlayView(content: content));
  }
}

class _PlayView extends ConsumerStatefulWidget {
  const _PlayView({required this.content});

  final LoadedContent content;

  @override
  ConsumerState<_PlayView> createState() => _PlayViewState();
}

class _PlayViewState extends ConsumerState<_PlayView> {
  var _shakeNumber = 0;

  void _playSoundFor(ActiveRun run, {required ActiveRun? previousRun}) {
    final hasNightFallen =
        run.state.phase == DayPhase.night && previousRun?.state.phase != DayPhase.night;
    final sound = hasNightFallen
        ? GameSound.night
        : soundForStep(run.lastStepEntries, widget.content.bundle);
    if (sound != null) {
      ref.read(gameSoundProvider)(sound);
    }
  }

  void _celebrateReachedGoal(ActiveRun run) {
    final bundle = widget.content.bundle;
    final level = bundle.levelOrNull(run.state.levelId);
    final goal = level == null ? null : reachedGoals(run.state, level, bundle).lastOrNull;
    if (goal != null && run.lastStepEntries.any((entry) => entry is GoalReached)) {
      showGoalCelebration(context, goal);
    }
  }

  @override
  Widget build(BuildContext context) {
    final content = widget.content;
    ref.listen<AsyncValue<RunSession>>(runSessionProvider, (previous, next) {
      final run = next.value?.run;
      if (run != null &&
          !identical(run, previous?.value?.run) &&
          isStrongMoment(run, content.bundle)) {
        GameFeedbackScope.maybeOf(context)?.onStrongEvent();
        if (isScreenShaking(run, content.bundle)) {
          setState(() => _shakeNumber++);
        }
      }
      if (run != null && !identical(run, previous?.value?.run)) {
        _celebrateReachedGoal(run);
        _playSoundFor(run, previousRun: previous?.value?.run);
      }
    });
    final sessionValue = ref.watch(runSessionProvider);
    if (sessionValue.hasError) {
      return ContentErrorScreen(onRetry: () => ref.invalidate(runSessionProvider));
    }
    final session = sessionValue.value;
    if (session == null) {
      return const LoadingScreen();
    }
    final run = session.run;
    if (run == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          context.go(RoutePaths.menu);
        }
      });
      return const LoadingScreen();
    }
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          context.go(RoutePaths.menu);
        }
      },
      child: SleepTransition(
        run: run,
        billReminder: firstBillTextOrNull(run, AppLocalizations.of(context)),
        daysPerRun:
            content.bundle.levelOrNull(run.state.levelId)?.daysPerRun ?? run.state.dayNumber,
        onDayEnded: () =>
            ref.read(runSessionProvider.notifier).perform(const PlayerAction.dayEnded()),
        builder: (context, sleep) => run.state.hasEnded
            ? EndingView(run: run, content: content.bundle)
            : Shaker(
                shakeNumber: _shakeNumber,
                child: DayView(
                  run: run,
                  content: content.bundle,
                  onSleep: sleep.onSleep,
                  isSleeping: sleep.isSleeping,
                  sleeperKey: sleep.sleeperKey,
                ),
              ),
      ),
    );
  }
}
