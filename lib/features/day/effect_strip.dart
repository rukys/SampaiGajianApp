import 'package:material_ui/material_ui.dart';

import '../../app/formatting/rupiah_format.dart';
import '../../app/labels/game_labels.dart';
import '../../app/theme/game_motion.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/effect_chip.dart';
import '../../app/widgets/entrance_motion.dart';
import '../../core/content/content_bundle.dart';
import '../../core/engine/run_log_entry.dart';
import '../../l10n/generated/app_localizations.dart';

typedef EffectLabel = ({String text, EffectTone tone});

List<EffectLabel> effectLabelsFor(
  List<RunLogEntry> entries,
  ContentBundle content,
  AppLocalizations strings,
) {
  final bets = entries.whereType<BetSettled>().toList();
  return [
    for (final bet in bets) _betLabel(bet, strings),
    for (final entry in entries)
      ...switch (entry) {
        ChoiceMade() => _statLabels(
          strings,
          moneyRupiah: bets.isEmpty ? entry.moneyDeltaRupiah : 0,
          energy: entry.energyDelta,
          mood: entry.moodDelta,
          relationships: entry.relationshipsDelta,
        ),
        DailyActionTaken() => _statLabels(
          strings,
          moneyRupiah: entry.moneyDeltaRupiah,
          energy: entry.energyDelta,
          mood: entry.moodDelta,
          relationships: entry.relationshipsDelta,
        ),
        RoutineFollowed() => [?_routineLabelOrNull(entry, strings)],
        GoalDeposited(:final amountRupiah) => [
          (text: strings.goalDepositEffect(formatRupiah(amountRupiah)), tone: EffectTone.positive),
        ],
        GoalReached() => [(text: strings.goalReachedEffect, tone: EffectTone.positive)],
        LoanTaken(:final loanProductId, :final receivedRupiah) => [
          (
            text: strings.loanReceived(
              content.loanProductOrNull(loanProductId)?.lenderName ?? loanProductId.value,
              formatRupiah(receivedRupiah),
            ),
            tone: EffectTone.negative,
          ),
        ],
        _ => const [],
      },
  ];
}

EffectTone _toneOf(int delta) => delta > 0 ? EffectTone.positive : EffectTone.negative;

List<EffectLabel> _statLabels(
  AppLocalizations strings, {
  required int moneyRupiah,
  required int energy,
  required int mood,
  required int relationships,
}) {
  return [
    if (moneyRupiah != 0) (text: formatRupiahChange(moneyRupiah), tone: _toneOf(moneyRupiah)),
    for (final (name, delta) in [
      (strings.statEnergy, energy),
      (strings.statMood, mood),
      (strings.statRelationships, relationships),
    ])
      if (delta != 0)
        (text: strings.statChange(name, formatSignedNumber(delta)), tone: _toneOf(delta)),
  ];
}

EffectLabel? _routineLabelOrNull(RoutineFollowed entry, AppLocalizations strings) {
  final category = strings.categoryLabel(entry.category);
  if (entry.isBroke) {
    return (text: strings.routineBrokeEffect(category), tone: EffectTone.negative);
  }
  if (entry.moneyDeltaRupiah == 0) {
    return null;
  }
  return (
    text: strings.categoryChange(category, formatRupiahChange(entry.moneyDeltaRupiah)),
    tone: _toneOf(entry.moneyDeltaRupiah),
  );
}

EffectLabel _betLabel(BetSettled bet, AppLocalizations strings) {
  final netRupiah = bet.payoutRupiah - bet.stakeRupiah;
  return netRupiah < 0
      ? (text: strings.betLost(formatRupiah(-netRupiah)), tone: EffectTone.negative)
      : (text: strings.betWon(formatRupiah(netRupiah)), tone: EffectTone.neutral);
}

class EffectStrip extends StatefulWidget {
  const EffectStrip({super.key, required this.labels});

  final List<EffectLabel> labels;

  @override
  State<EffectStrip> createState() => _EffectStripState();
}

class _EffectStripState extends State<EffectStrip> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: GameMotion.effectChipEnter * 2 + GameMotion.effectChipHold,
  );

  @override
  void initState() {
    super.initState();
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.labels.isEmpty) {
      return const SizedBox.shrink();
    }
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final fadeWeight = GameMotion.effectChipEnter.inMilliseconds.toDouble();
    final holdWeight = GameMotion.effectChipHold.inMilliseconds.toDouble();
    final opacity = TweenSequence<double>([
      TweenSequenceItem(
        tween: reduceMotion
            ? ConstantTween<double>(1)
            : Tween<double>(begin: 0, end: 1).chain(CurveTween(curve: GameMotion.effectChipCurve)),
        weight: fadeWeight,
      ),
      TweenSequenceItem(tween: ConstantTween<double>(1), weight: holdWeight),
      TweenSequenceItem(
        tween: reduceMotion ? ConstantTween<double>(0) : Tween<double>(begin: 1, end: 0),
        weight: fadeWeight,
      ),
    ]).animate(_controller);
    final spacing = context.gameSpacing;
    return Semantics(
      liveRegion: true,
      child: FadeTransition(
        opacity: opacity,
        child: Wrap(
          alignment: WrapAlignment.center,
          spacing: spacing.small,
          runSpacing: spacing.small,
          children: [
            for (final (index, label) in widget.labels.indexed)
              EntranceMotion(
                duration: GameMotion.effectChipEnter,
                delay: GameMotion.effectChipGap * index,
                curve: GameMotion.effectChipPopCurve,
                builder: (context, share, child) => Transform.scale(scale: share, child: child),
                child: EffectChip(text: label.text, tone: label.tone),
              ),
          ],
        ),
      ),
    );
  }
}
