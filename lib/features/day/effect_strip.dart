import 'package:material_ui/material_ui.dart';

import '../../app/formatting/rupiah_format.dart';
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
  EffectTone toneOf(int delta) => delta > 0 ? EffectTone.positive : EffectTone.negative;
  final bets = entries.whereType<BetSettled>().toList();
  return [
    for (final bet in bets) _betLabel(bet, strings),
    for (final entry in entries.whereType<ChoiceMade>()) ...[
      if (entry.moneyDeltaRupiah != 0 && bets.isEmpty)
        (text: formatRupiahChange(entry.moneyDeltaRupiah), tone: toneOf(entry.moneyDeltaRupiah)),
      if (entry.energyDelta != 0)
        (
          text: strings.statChange(strings.statEnergy, formatSignedNumber(entry.energyDelta)),
          tone: toneOf(entry.energyDelta),
        ),
      if (entry.moodDelta != 0)
        (
          text: strings.statChange(strings.statMood, formatSignedNumber(entry.moodDelta)),
          tone: toneOf(entry.moodDelta),
        ),
      if (entry.relationshipsDelta != 0)
        (
          text: strings.statChange(
            strings.statRelationships,
            formatSignedNumber(entry.relationshipsDelta),
          ),
          tone: toneOf(entry.relationshipsDelta),
        ),
    ],
    for (final entry in entries.whereType<LoanTaken>())
      (
        text: strings.loanReceived(
          content.loanProductOrNull(entry.loanProductId)?.lenderName ?? entry.loanProductId.value,
          formatRupiah(entry.receivedRupiah),
        ),
        tone: EffectTone.negative,
      ),
  ];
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
