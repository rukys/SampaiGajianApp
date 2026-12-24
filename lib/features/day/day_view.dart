import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/formatting/rupiah_format.dart';
import '../../app/labels/game_labels.dart';
import '../../app/route_paths.dart';
import '../../app/theme/game_scene.dart';
import '../../app/widgets/game_screen_frame.dart';
import '../../app/widgets/screen_header.dart';
import '../../core/content/content_bundle.dart';
import '../../core/content/day_phase.dart';
import '../../core/engine/player_action.dart';
import '../../core/session/active_run.dart';
import '../../core/session/session_providers.dart';
import '../../l10n/generated/app_localizations.dart';
import '../event_card/event_card_view.dart';
import '../night_summary/night_summary_view.dart';
import 'choice_feedback.dart';
import 'stat_panel.dart';
import 'wallet_panel.dart';

class DayView extends ConsumerWidget {
  const DayView({super.key, required this.run, required this.content});

  final ActiveRun run;
  final ContentBundle content;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final state = run.state;
    final daysPerRun = content.levelOrNull(state.levelId)?.daysPerRun ?? state.dayNumber;
    final eventId = state.currentEventIdOrNull;
    final card = eventId == null ? null : content.eventCardOrNull(eventId);
    final controller = ref.read(runSessionProvider.notifier);
    final isNight = state.phase == DayPhase.night;
    return GameScreenFrame(
      scene: isNight ? GameScene.night : GameScene.day,
      header: ScreenHeader(
        title: strings.dayHeader(state.dayNumber, daysPerRun, strings.phaseLabel(state.phase)),
        backLabel: strings.menuButton,
        onBack: () => context.go(RoutePaths.menu),
        trailing: Chip(label: Text(formatRupiah(state.stats.moneyRupiah))),
      ),
      footer: card == null
          ? SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => controller.perform(
                  isNight ? const PlayerAction.dayEnded() : const PlayerAction.phaseEnded(),
                ),
                child: Text(strings.phaseAdvanceLabel(state.phase)),
              ),
            )
          : null,
      children: [
        StatPanel(stats: state.stats),
        if (state.debtLedger.hasDebts || state.stats.creditScore != null)
          WalletPanel(state: state, content: content),
        if (hasChoiceFeedback(run.lastStepEntries))
          ChoiceFeedback(entries: run.lastStepEntries, content: content),
        if (card != null)
          EventCardView(
            key: ValueKey('${state.dayNumber}-${card.id.value}'),
            card: card,
            phase: state.phase,
            onChoose: (choiceIndex) =>
                controller.perform(PlayerAction.choiceSelected(choiceIndex: choiceIndex)),
          )
        else if (isNight)
          NightSummaryView(run: run, content: content),
      ],
    );
  }
}
