import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/route_paths.dart';
import '../../app/theme/game_scene.dart';
import '../../app/widgets/button_pair.dart';
import '../../app/widgets/chunky_button.dart';
import '../../app/widgets/content_gate.dart';
import '../../app/widgets/game_screen_frame.dart';
import '../../app/widgets/screen_header.dart';
import '../../core/session/session_providers.dart';
import '../../l10n/generated/app_localizations.dart';
import 'report_view.dart';
import 'share_report_sheet.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentGate(
      builder: (context, content) => Consumer(
        builder: (context, ref, child) {
          final strings = AppLocalizations.of(context);
          final reportState = ref.watch(runReportProvider);
          final report = reportState.value;
          final run = ref.watch(runSessionProvider).value?.run;
          final isStillLoading = reportState.isLoading || ref.watch(runSessionProvider).isLoading;
          if (report == null || run == null) {
            if (isStillLoading) {
              return const LoadingScreen();
            }
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (context.mounted) {
                context.go(RoutePaths.menu);
              }
            });
            return const LoadingScreen();
          }
          return GameScreenFrame(
            scene: GameScene.day,
            header: ScreenHeader(
              title: strings.reportTitle,
              backLabel: strings.backButton,
              onBack: () => context.go(RoutePaths.play),
            ),
            footer: ButtonPair(
              first: ChunkyButton(
                label: strings.shareButton,
                onPressed: () => showShareReportSheet(
                  context,
                  report: report,
                  run: run,
                  content: content.bundle,
                ),
              ),
              second: ChunkyButton(
                label: strings.backToMapButton,
                variant: ChunkyButtonVariant.primary,
                onPressed: () => context.go(RoutePaths.levelSelect),
              ),
            ),
            children: [ReportView(report: report, content: content.bundle)],
          );
        },
      ),
    );
  }
}
