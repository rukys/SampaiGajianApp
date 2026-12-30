import 'package:material_ui/material_ui.dart';

import '../../../app/formatting/rupiah_format.dart';
import '../../../app/theme/game_theme_context.dart';
import '../../../app/widgets/chunky_button.dart';
import '../../../app/widgets/progress_track.dart';
import '../../../app/widgets/rolling_rupiah.dart';
import '../../../app/widgets/stamp_label.dart';
import '../../../app/widgets/thumbnail_row.dart';
import '../../../core/content/personal_goal.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'savings_piggy.dart';

class GoalPanel extends StatelessWidget {
  const GoalPanel({
    super.key,
    required this.goal,
    required this.savedRupiah,
    required this.isReached,
    this.isFirstGoal = true,
  });

  final PersonalGoal goal;
  final int savedRupiah;
  final bool isReached;
  final bool isFirstGoal;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final spacing = context.gameSpacing;
    final typography = context.gameTypography;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ThumbnailRow(
          illustration: goal.illustration,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                isFirstGoal || isReached ? strings.planGoalTitle : strings.planNextGoalTitle,
                style: typography.caption,
              ),
              Text(goal.title, style: typography.titleMedium),
              if (!isReached) _Savings(goal: goal, savedRupiah: savedRupiah),
            ],
          ),
        ),
        SizedBox(height: spacing.small),
        Text(isReached ? goal.reachedText : goal.reason, style: typography.bodyMedium),
        if (isReached)
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: spacing.small),
              child: StampLabel(text: strings.planGoalReachedStamp),
            ),
          ),
      ],
    );
  }
}

class SavingsWithdrawal extends StatelessWidget {
  const SavingsWithdrawal({super.key, required this.savedRupiah, required this.onWithdrawn});

  final int savedRupiah;
  final VoidCallback onWithdrawn;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final spacing = context.gameSpacing;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ChunkyButton(
          label: strings.planGoalWithdraw(formatRupiah(savedRupiah)),
          onPressed: onWithdrawn,
        ),
        SizedBox(height: spacing.small),
        Text(
          strings.planGoalReturnNote,
          style: context.gameTypography.caption.copyWith(color: context.gameColors.mutedText),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _Savings extends StatelessWidget {
  const _Savings({required this.goal, required this.savedRupiah});

  final PersonalGoal goal;
  final int savedRupiah;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final price = formatRupiah(goal.priceRupiah);
    return Semantics(
      container: true,
      label: strings.planGoalProgressSemantics(goal.title, formatRupiah(savedRupiah), price),
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          RollingRupiah(
            amountRupiah: savedRupiah,
            builder: (context, amount) => Text(
              strings.planGoalProgress(amount, price),
              style: context.gameTypography.labelMedium,
            ),
          ),
          SizedBox(height: context.gameSpacing.extraSmall),
          Row(
            children: [
              Expanded(
                child: ProgressTrack(
                  fraction: (savedRupiah / goal.priceRupiah).clamp(0.0, 1.0),
                  fillColor: context.gameColors.good,
                ),
              ),
              SizedBox(width: context.gameSpacing.small),
              SavingsPiggy(savedRupiah: savedRupiah),
            ],
          ),
        ],
      ),
    );
  }
}
