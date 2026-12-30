import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/route_paths.dart';
import '../../app/widgets/content_gate.dart';
import '../../app/widgets/game_feedback_scope.dart';
import '../../app/widgets/shaker.dart';
import '../../core/engine/player_action.dart';
import '../../core/session/loaded_content.dart';
import '../../core/session/run_session.dart';
import '../../core/session/session_providers.dart';
import '../../l10n/generated/app_localizations.dart';
import '../ending/ending_view.dart';
import '../sleep/sleep_transition.dart';
import 'day_view.dart';
import 'phone/notifications_app.dart';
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
