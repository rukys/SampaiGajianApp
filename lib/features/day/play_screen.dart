import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/route_paths.dart';
import '../../app/widgets/content_gate.dart';
import '../../app/widgets/game_feedback_scope.dart';
import '../../core/session/loaded_content.dart';
import '../../core/session/run_session.dart';
import '../../core/session/session_providers.dart';
import '../ending/ending_view.dart';
import 'day_view.dart';
import 'strong_moment.dart';

class PlayScreen extends StatelessWidget {
  const PlayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentGate(builder: (context, content) => _PlayView(content: content));
  }
}

class _PlayView extends ConsumerWidget {
  const _PlayView({required this.content});

  final LoadedContent content;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<AsyncValue<RunSession>>(runSessionProvider, (previous, next) {
      final run = next.value?.run;
      if (run != null &&
          !identical(run, previous?.value?.run) &&
          isStrongMoment(run, content.bundle)) {
        GameFeedbackScope.maybeOf(context)?.onStrongEvent();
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
      child: run.state.hasEnded
          ? EndingView(run: run, content: content.bundle)
          : DayView(run: run, content: content.bundle),
    );
  }
}
