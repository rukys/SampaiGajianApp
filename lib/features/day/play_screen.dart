import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/route_paths.dart';
import '../../app/theme/game_scene.dart';
import '../../app/widgets/game_screen_frame.dart';
import '../../app/widgets/simple_card.dart';
import '../../core/session/session_providers.dart';
import '../../l10n/generated/app_localizations.dart';
import '../ending/ending_view.dart';
import 'day_view.dart';

class PlayScreen extends ConsumerWidget {
  const PlayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final contentValue = ref.watch(contentProvider);
    final sessionValue = ref.watch(runSessionProvider);
    if (contentValue.hasError || sessionValue.hasError) {
      return GameScreenFrame(
        scene: GameScene.day,
        children: [SimpleCard(child: Text(strings.contentLoadFailed))],
      );
    }
    final content = contentValue.value;
    final session = sessionValue.value;
    if (content == null || session == null) {
      return const _LoadingFrame();
    }
    final run = session.run;
    if (run == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          context.go(RoutePaths.menu);
        }
      });
      return const _LoadingFrame();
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

class _LoadingFrame extends StatelessWidget {
  const _LoadingFrame();

  @override
  Widget build(BuildContext context) {
    return GameScreenFrame(
      scene: GameScene.day,
      children: [
        Center(
          child: CircularProgressIndicator(
            semanticsLabel: AppLocalizations.of(context).loadingLabel,
          ),
        ),
      ],
    );
  }
}
