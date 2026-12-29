import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/assets/svg_assets.dart';
import '../../app/formatting/rupiah_format.dart';
import '../../app/labels/game_labels.dart';
import '../../app/route_paths.dart';
import '../../app/theme/game_scene.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/chunky_button.dart';
import '../../app/widgets/counter_pill.dart';
import '../../app/widgets/game_screen_frame.dart';
import '../../app/widgets/game_svg.dart';
import '../../app/widgets/screen_header.dart';
import '../../core/content/content_bundle.dart';
import '../../core/content/day_phase.dart';
import '../../core/engine/player_action.dart';
import '../../core/session/active_run.dart';
import '../../core/session/session_providers.dart';
import '../../l10n/generated/app_localizations.dart';
import '../event_card/event_card_overlay.dart';
import '../event_card/event_card_view.dart';
import '../night_summary/night_summary_view.dart';
import 'effect_strip.dart';
import 'phone/day_phone.dart';
import 'portrait_for_stats.dart';
import 'stat_panel.dart';

class DayView extends ConsumerWidget {
  const DayView({super.key, required this.run, required this.content});

  final ActiveRun run;
  final ContentBundle content;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final state = run.state;
    final level = content.levelOrNull(state.levelId);
    final daysPerRun = level?.daysPerRun ?? state.dayNumber;
    final eventId = state.currentEventIdOrNull;
    final card = eventId == null ? null : content.eventCardOrNull(eventId);
    final controller = ref.read(runSessionProvider.notifier);
    final isNight = state.phase == DayPhase.night;
    final money = formatRupiah(state.stats.moneyRupiah);
    return GameScreenFrame(
      scene: isNight ? GameScene.night : GameScene.day,
      header: ScreenHeader(
        title: strings.dayHeader(state.dayNumber, daysPerRun, strings.phaseLabel(state.phase)),
        backLabel: strings.backToMenuTooltip,
        onBack: () => context.go(RoutePaths.menu),
        trailing: CounterPill(
          text: money,
          semanticLabel: strings.moneyCounterSemantics(money),
          icon: GameSvg(
            assetPath: SvgAssets.money,
            size: Size.square(context.gameSizes.statusIcon),
          ),
        ),
      ),
      footer: card == null
          ? ChunkyButton(
              label: strings.phaseAdvanceLabel(state.phase),
              variant: ChunkyButtonVariant.primary,
              onPressed: () => controller.perform(
                isNight ? const PlayerAction.dayEnded() : const PlayerAction.phaseEnded(),
              ),
            )
          : null,
      isContentBlocked: card != null,
      overlay: EventCardOverlay(
        effects: EffectStrip(
          key: ValueKey(run.logEntries.length),
          labels: effectLabelsFor(run.lastStepEntries, content, strings),
        ),
        card: card == null
            ? null
            : EventCardView(
                key: ValueKey('${state.dayNumber}-${card.id.value}-${run.logEntries.length}'),
                card: card,
                phase: state.phase,
                content: content,
                moneyRupiah: state.stats.moneyRupiah,
                onChoose: (choiceIndex) =>
                    controller.perform(PlayerAction.choiceSelected(choiceIndex: choiceIndex)),
              ),
      ),
      children: [
        StatPanel(
          stats: state.stats,
          characterName: level?.characterName ?? '',
          portrait: level == null ? null : portraitForStats(level, state.stats),
        ),
        if (isNight && card == null) NightSummaryView(run: run, content: content),
        DayPhone(run: run, content: content),
      ],
    );
  }
}
