import 'package:material_ui/material_ui.dart';

import '../../../app/assets/category_icons.dart';
import '../../../app/assets/svg_assets.dart';
import '../../../app/formatting/rupiah_format.dart';
import '../../../app/theme/game_theme_context.dart';
import '../../../app/widgets/activity_row.dart';
import '../../../app/widgets/dashed_divider.dart';
import '../../../app/widgets/game_svg.dart';
import '../../../app/widgets/labeled_amount_row.dart';
import '../../../core/content/content_bundle.dart';
import '../../../core/content/content_ids.dart';
import '../../../core/content/daily_action.dart';
import '../../../core/content/daily_routine.dart';
import '../../../core/content/level_definition.dart';
import '../../../core/engine/daily_action_rules.dart';
import '../../../core/engine/game_state.dart';
import '../../../core/engine/personal_goal_rules.dart';
import '../../../core/engine/routine_rules.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'goal_panel.dart';

class PlanApp extends StatelessWidget {
  const PlanApp({
    super.key,
    required this.state,
    required this.content,
    required this.onActionSelected,
    required this.onSavingsWithdrawn,
  });

  final GameState state;
  final ContentBundle content;
  final ValueChanged<DailyActionId> onActionSelected;
  final VoidCallback onSavingsWithdrawn;

  @override
  Widget build(BuildContext context) {
    final level = content.levelOrNull(state.levelId);
    if (level == null) {
      return const SizedBox.shrink();
    }
    final strings = AppLocalizations.of(context);
    final spacing = context.gameSpacing;
    final typography = context.gameTypography;
    final activeGoal = activeGoalOrNull(state, level, content);
    final goal = activeGoal ?? reachedGoals(state, level, content).lastOrNull;
    final actions = offeredDailyActions(state, level, content);
    final routines = activeRoutines(state, level);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (goal != null) ...[
          GoalPanel(
            goal: goal,
            savedRupiah: state.goalSavingsRupiah,
            isReached: activeGoal == null,
            isFirstGoal: !state.hasReachedGoal,
          ),
          const DashedDivider(),
        ],
        if (hasUsedDailyAction(state) || actions.isNotEmpty) ...[
          Text(strings.planActionsTitle, style: typography.titleMedium),
          Text(
            hasUsedDailyAction(state) ? strings.planActionDone : strings.planActionsHint,
            style: typography.bodyMedium,
          ),
          if (!hasUsedDailyAction(state))
            for (final action in actions) ...[
              SizedBox(height: spacing.small),
              _DailyActionRow(
                action: action,
                isAffordable:
                    dailyActionCostRupiah(action, state, level, content) <= 0 ||
                    dailyActionCostRupiah(action, state, level, content) <= state.stats.moneyRupiah,
                onSelected: () => onActionSelected(action.id),
              ),
            ],
          const DashedDivider(),
        ],
        if (routines.isNotEmpty) ...[
          Text(strings.planRoutinesTitle, style: typography.titleMedium),
          for (final routine in routines) _RoutineRow(routine: routine, state: state),
        ],
        if (activeGoal != null && state.goalSavingsRupiah > 0) ...[
          const DashedDivider(),
          SavingsWithdrawal(savedRupiah: state.goalSavingsRupiah, onWithdrawn: onSavingsWithdrawn),
        ],
      ],
    );
  }
}

List<DailyAction> offeredDailyActions(
  GameState state,
  LevelDefinition level,
  ContentBundle content,
) {
  return [
    for (final action in content.dailyActions)
      if (isDailyActionOffered(action, state, level, content)) action,
  ];
}

class _DailyActionRow extends StatelessWidget {
  const _DailyActionRow({
    required this.action,
    required this.isAffordable,
    required this.onSelected,
  });

  final DailyAction action;
  final bool isAffordable;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final description = isAffordable ? action.description : strings.planActionTooExpensive;
    return ActivityRow(
      label: action.label,
      description: description,
      semanticLabel: strings.planActionSemantics(action.label, description),
      leading: GameSvg(
        assetPath: action.saveToGoalRupiah == null
            ? categoryIconPath(action.category)
            : SvgAssets.piggyBank,
        size: Size.square(context.gameSizes.appIcon),
      ),
      onPressed: isAffordable ? onSelected : null,
    );
  }
}

class _RoutineRow extends StatelessWidget {
  const _RoutineRow({required this.routine, required this.state});

  final DailyRoutine routine;
  final GameState state;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final coveredDay = state.coveredDayByRoutineId[routine.id];
    final costRupiah = -routine.effects.moneyRupiah;
    final amount = coveredDay == state.dayNumber + 1
        ? strings.planRoutineCoveredTomorrow
        : coveredDay == state.dayNumber
        ? strings.planRoutineCoveredToday
        : costRupiah <= 0
        ? strings.planRoutineFree
        : strings.planRoutineCost(formatRupiah(costRupiah));
    return LabeledAmountRow(
      label: routine.label,
      amount: amount,
      iconPath: categoryIconPath(routine.category),
    );
  }
}
