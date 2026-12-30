import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/button_pair.dart';
import '../../app/widgets/chunky_button.dart';
import '../../app/widgets/game_card.dart';
import '../../core/engine/day_cycle.dart';
import '../../core/engine/game_state.dart';
import '../../core/session/player_progress.dart';
import '../../core/session/session_providers.dart';
import '../../l10n/generated/app_localizations.dart';

bool isGuideNeeded(GameState state, PlayerProgress? progress) {
  return state.dayNumber == paydayNumber && progress != null && !progress.hasSeenGuide;
}

class FirstDayGuide extends ConsumerStatefulWidget {
  const FirstDayGuide({super.key});

  @override
  ConsumerState<FirstDayGuide> createState() => _FirstDayGuideState();
}

class _FirstDayGuideState extends ConsumerState<FirstDayGuide> {
  var _stepIndex = 0;

  void _finish() => ref.read(progressProvider.notifier).recordGuideSeen();

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final spacing = context.gameSpacing;
    final typography = context.gameTypography;
    final steps = [
      strings.guideStatsStep,
      strings.guidePlanStep,
      strings.guidePhoneStep,
      strings.guideNightStep,
    ];
    final isLastStep = _stepIndex == steps.length - 1;
    return GameCard(
      color: context.gameColors.sheet,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            liveRegion: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  strings.guideTitle(_stepIndex + 1, steps.length),
                  style: typography.titleMedium,
                ),
                SizedBox(height: spacing.extraSmall),
                Text(steps[_stepIndex], style: typography.bodyMedium),
              ],
            ),
          ),
          SizedBox(height: spacing.mediumSmall),
          if (isLastStep)
            ChunkyButton(label: strings.guideDoneButton, onPressed: _finish)
          else
            ButtonPair(
              first: ChunkyButton(label: strings.guideSkipButton, onPressed: _finish),
              second: ChunkyButton(
                label: strings.guideNextButton,
                onPressed: () => setState(() => _stepIndex++),
              ),
            ),
        ],
      ),
    );
  }
}
