import 'package:material_ui/material_ui.dart';

import '../../app/assets/svg_assets.dart';
import '../../app/formatting/rupiah_format.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/chat_bubble.dart';
import '../../app/widgets/chunky_button.dart';
import '../../app/widgets/circle_icon_button.dart';
import '../../app/widgets/counter_pill.dart';
import '../../app/widgets/credit_score_meter.dart';
import '../../app/widgets/dashed_divider.dart';
import '../../app/widgets/debt_row.dart';
import '../../app/widgets/effect_chip.dart';
import '../../app/widgets/game_card.dart';
import '../../app/widgets/game_dialog.dart';
import '../../app/widgets/game_svg.dart';
import '../../app/widgets/labeled_amount_row.dart';
import '../../app/widgets/level_node.dart';
import '../../app/widgets/phone_app_tab.dart';
import '../../app/widgets/phone_frame.dart';
import '../../app/widgets/ribbon_banner.dart';
import '../../app/widgets/star_row.dart';
import '../../app/widgets/stat_bar.dart';
import '../../app/widgets/temptation_ad.dart';
import '../../core/content/ending_definition.dart';
import '../../core/engine/player_stats.dart';
import '../../l10n/generated/app_localizations.dart';

const _sampleDay = 3;
const _sampleDaysPerRun = 30;
const _sampleLockedLevel = 2;
const _sampleEnergy = 70;
const _sampleMood = 50;
const _sampleRelationships = 80;
const _sampleMoneyChangeRupiah = -20000;
const _sampleEnergyChange = -15;
const _sampleRelationshipsChange = 6;
const _sampleBestStars = 2;
const _sampleLevelNumbers = (completed: 1, open: 2, locked: 3);
const _sampleMoneyRupiah = 412000;
const _sampleLunchRupiah = -18000;
const _samplePayLaterRupiah = 250000;
const _samplePayLaterInterestRupiah = 1000;
const _samplePayLaterDueDay = 18;
const _sampleFastLoanRupiah = 1060000;
const _sampleFastLoanInterestRupiah = 20000;
const _sampleFastLoanDueDay = 5;
const _sampleCreditScore = 2;
const _sampleWorstCreditScore = 5;

class ComponentShowcase extends StatelessWidget {
  const ComponentShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    const sections = <Widget>[
      _ButtonSamples(),
      _RibbonSamples(),
      _StatSamples(),
      _StarAndLevelSamples(),
      _PhoneSample(),
      _MoneySamples(),
      _OverlaySamples(),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (index, section) in sections.indexed) ...[
          if (index > 0) SizedBox(height: spacing.gapBetweenCards),
          section,
        ],
      ],
    );
  }
}

class _Stack extends StatelessWidget {
  const _Stack(this.children);

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final gap = context.gameSpacing.mediumSmall;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (index, child) in children.indexed) ...[
          if (index > 0) SizedBox(height: gap),
          child,
        ],
      ],
    );
  }
}

class _PendingIcon extends StatelessWidget {
  const _PendingIcon();

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final iconSize = context.gameSizes.statusIcon;
    return Semantics(
      label: AppLocalizations.of(context).debugPendingIcon,
      child: Container(
        width: iconSize,
        height: iconSize,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: colors.mutedText, width: context.gameShapes.outlineThin),
        ),
      ),
    );
  }
}

class _ButtonSamples extends StatelessWidget {
  const _ButtonSamples();

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    void noop() {}
    return GameCard(
      child: _Stack([
        ChunkyButton(
          label: strings.playButton,
          variant: ChunkyButtonVariant.primary,
          onPressed: noop,
        ),
        ChunkyButton(label: strings.debugSampleDeclineButton, onPressed: noop),
        ChunkyButton(
          label: strings.debugSampleDangerButton,
          variant: ChunkyButtonVariant.danger,
          onPressed: noop,
        ),
        ChunkyButton(label: strings.levelLabel(_sampleLockedLevel), onPressed: null),
        Align(
          alignment: Alignment.centerLeft,
          child: CircleIconButton(
            icon: const _PendingIcon(),
            semanticLabel: strings.backToMenuTooltip,
            onPressed: noop,
          ),
        ),
      ]),
    );
  }
}

class _RibbonSamples extends StatelessWidget {
  const _RibbonSamples();

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return _Stack([
      Center(
        child: RibbonBanner(
          text: strings.dayHeader(_sampleDay, _sampleDaysPerRun, strings.phaseMorning),
        ),
      ),
      Center(
        child: RibbonBanner(text: strings.appTitle, size: RibbonSize.display),
      ),
      Center(
        child: RibbonBanner(text: strings.debugSampleNeutralRibbon, tone: RibbonTone.neutral),
      ),
    ]);
  }
}

class _StatSamples extends StatelessWidget {
  const _StatSamples();

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final colors = context.gameColors;
    final iconSize = Size.square(context.gameSizes.statusIcon);
    return GameCard(
      child: _Stack([
        StatBar(
          label: strings.statEnergy,
          value: _sampleEnergy,
          maxValue: maxStatValue,
          fillColor: colors.energyBarFill,
          icon: GameSvg(assetPath: SvgAssets.energy, size: iconSize),
        ),
        StatBar(
          label: strings.statMood,
          value: _sampleMood,
          maxValue: maxStatValue,
          fillColor: colors.moodBarFill,
          icon: const _PendingIcon(),
        ),
        StatBar(
          label: strings.statRelationships,
          value: _sampleRelationships,
          maxValue: maxStatValue,
          fillColor: colors.relationshipsBarFill,
          icon: const _PendingIcon(),
        ),
        Wrap(
          spacing: context.gameSpacing.small,
          runSpacing: context.gameSpacing.small,
          children: [
            EffectChip(
              text: formatRupiahChange(_sampleMoneyChangeRupiah),
              tone: EffectTone.negative,
            ),
            EffectChip(
              text: strings.statChange(strings.statEnergy, formatSignedNumber(_sampleEnergyChange)),
              tone: EffectTone.negative,
            ),
            EffectChip(
              text: strings.statChange(
                strings.statRelationships,
                formatSignedNumber(_sampleRelationshipsChange),
              ),
              tone: EffectTone.positive,
            ),
          ],
        ),
      ]),
    );
  }
}

class _StarAndLevelSamples extends StatefulWidget {
  const _StarAndLevelSamples();

  @override
  State<_StarAndLevelSamples> createState() => _StarAndLevelSamplesState();
}

class _StarAndLevelSamplesState extends State<_StarAndLevelSamples> {
  var _replayCount = 0;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final spacing = context.gameSpacing;
    void noop() {}
    return GameCard(
      child: _Stack([
        Wrap(
          spacing: spacing.medium,
          runSpacing: spacing.small,
          alignment: WrapAlignment.center,
          children: [
            for (var stars = 0; stars <= maxEndingStars; stars++) StarRow(filledCount: stars),
          ],
        ),
        Center(
          child: StarRow(
            key: ValueKey(_replayCount),
            filledCount: _sampleBestStars,
            animatesEntrance: true,
          ),
        ),
        ChunkyButton(
          label: strings.debugReplayStarsButton,
          onPressed: () => setState(() => _replayCount++),
        ),
        Wrap(
          spacing: spacing.large,
          runSpacing: spacing.small,
          alignment: WrapAlignment.center,
          children: [
            LevelNode(
              levelNumber: _sampleLevelNumbers.completed,
              state: LevelNodeState.completed,
              bestStars: _sampleBestStars,
              semanticLabel: strings.levelNodeCompleted(
                _sampleLevelNumbers.completed,
                _sampleBestStars,
              ),
              onPressed: noop,
            ),
            LevelNode(
              levelNumber: _sampleLevelNumbers.open,
              state: LevelNodeState.open,
              semanticLabel: strings.levelLabel(_sampleLevelNumbers.open),
              onPressed: noop,
            ),
            LevelNode(
              levelNumber: _sampleLevelNumbers.locked,
              state: LevelNodeState.locked,
              semanticLabel: strings.levelNodeLocked(_sampleLevelNumbers.locked),
              onPressed: noop,
            ),
          ],
        ),
      ]),
    );
  }
}

class _PhoneSample extends StatefulWidget {
  const _PhoneSample();

  @override
  State<_PhoneSample> createState() => _PhoneSampleState();
}

class _PhoneSampleState extends State<_PhoneSample> {
  var _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    const pendingIcon = _PendingIcon();
    final apps = [
      PhoneAppTab(label: strings.appChat, icon: pendingIcon, badgeCount: 1),
      PhoneAppTab(label: strings.appWallet, icon: pendingIcon),
      PhoneAppTab(label: strings.appNotifications, icon: pendingIcon, badgeCount: 2),
      PhoneAppTab(label: strings.appCalendar, icon: pendingIcon),
    ];
    return PhoneFrame(
      apps: apps,
      selectedIndex: _selectedIndex,
      onAppSelected: (index) => setState(() => _selectedIndex = index),
      child: _Stack([
        ChatBubble(
          text: strings.debugSampleContactMessage,
          sender: ChatSender.contact,
          senderName: strings.debugSampleContactName,
          avatar: const _PendingIcon(),
        ),
        ChatBubble(text: strings.debugSamplePlayerMessage, sender: ChatSender.player),
        Text(strings.debugSamplePhoneContent, style: context.gameTypography.bodyMedium),
      ]),
    );
  }
}

class _MoneySamples extends StatelessWidget {
  const _MoneySamples();

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    void noop() {}
    final money = formatRupiah(_sampleMoneyRupiah);
    return _Stack([
      Align(
        alignment: Alignment.centerRight,
        child: CounterPill(text: money, semanticLabel: strings.debugMoneySemantics(money)),
      ),
      GameCard(
        child: _Stack([
          Text(strings.debugSampleCardTitle, style: context.gameTypography.titleMedium),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LabeledAmountRow(
                label: strings.debugSampleCardLine,
                amount: formatRupiahChange(_sampleLunchRupiah),
              ),
              const DashedDivider(),
              LabeledAmountRow(label: strings.summaryRemaining, amount: money),
            ],
          ),
          DebtRow(
            lenderName: strings.debugSamplePayLater,
            remainingAmount: formatRupiah(_samplePayLaterRupiah),
            interestText: strings.debugSampleInterest(formatRupiah(_samplePayLaterInterestRupiah)),
            dueText: strings.dueOnDay(_samplePayLaterDueDay),
            isOverdue: false,
          ),
          DebtRow(
            lenderName: strings.debugSampleFastLender,
            remainingAmount: formatRupiah(_sampleFastLoanRupiah),
            interestText: strings.debugSampleInterest(formatRupiah(_sampleFastLoanInterestRupiah)),
            dueText: strings.dueOnDay(_sampleFastLoanDueDay),
            isOverdue: true,
          ),
          CreditScoreMeter(
            score: _sampleCreditScore,
            worstScore: _sampleWorstCreditScore,
            label: strings.debugSampleCreditLabel,
          ),
        ]),
      ),
      TemptationAd(
        child: _Stack([
          Text(strings.debugSampleAdText, style: context.gameTypography.bodyLarge),
          ChunkyButton(label: strings.debugSampleAdAccept, onPressed: noop),
          ChunkyButton(label: strings.debugSampleAdDecline, onPressed: noop),
        ]),
      ),
    ]);
  }
}

class _OverlaySamples extends StatelessWidget {
  const _OverlaySamples();

  void _openDialog(BuildContext context) {
    final strings = AppLocalizations.of(context);
    showGameDialog<void>(
      context,
      builder: (dialogContext) => GameDialog(
        title: strings.exitToMenuTitle,
        actions: [
          ChunkyButton(
            label: strings.stayButton,
            variant: ChunkyButtonVariant.primary,
            onPressed: () => Navigator.of(dialogContext).pop(),
          ),
          ChunkyButton(
            label: strings.exitToMenuConfirm,
            onPressed: () => Navigator.of(dialogContext).pop(),
          ),
        ],
        child: Text(strings.exitToMenuMessage, style: context.gameTypography.bodyMedium),
      ),
    );
  }

  void _openSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.all(context.gameSpacing.medium),
        child: Text(
          AppLocalizations.of(context).debugSampleSheetText,
          style: context.gameTypography.bodyMedium,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return GameCard(
      child: _Stack([
        ChunkyButton(label: strings.debugOpenDialogButton, onPressed: () => _openDialog(context)),
        ChunkyButton(label: strings.debugOpenSheetButton, onPressed: () => _openSheet(context)),
      ]),
    );
  }
}
