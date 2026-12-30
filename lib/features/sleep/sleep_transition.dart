import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../core/session/active_run.dart';
import '../day/character_condition.dart';
import 'sleep_overlay.dart';
import 'sleep_timeline.dart';

typedef SleepControls = ({VoidCallback onSleep, bool isSleeping, Key sleeperKey});

class SleepTransition extends StatefulWidget {
  const SleepTransition({
    super.key,
    required this.run,
    required this.daysPerRun,
    required this.billReminder,
    required this.onDayEnded,
    required this.builder,
  });

  final ActiveRun run;
  final int daysPerRun;
  final String? billReminder;
  final Future<void> Function() onDayEnded;
  final Widget Function(BuildContext context, SleepControls sleep) builder;

  @override
  State<SleepTransition> createState() => _SleepTransitionState();
}

class _SleepTransitionState extends State<SleepTransition> with SingleTickerProviderStateMixin {
  final _sleeperKey = GlobalKey();
  late final AnimationController _progress;
  var _isSleeping = false;
  var _hasEndedDay = false;
  var _isOpening = false;
  var _dayBeforeSleep = 0;
  var _isRestless = false;
  String? _billReminder;
  Offset? _irisCenter;

  bool get _endedBeforePayday {
    final state = widget.run.state;
    return state.hasEnded && state.dayNumber < widget.daysPerRun;
  }

  @override
  void initState() {
    super.initState();
    _progress = AnimationController(vsync: this, duration: SleepTimeline.total)
      ..addListener(_followProgress)
      ..addStatusListener(_finishWhenCompleted);
  }

  @override
  void didUpdateWidget(SleepTransition oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_isSleeping && _hasEndedDay && _endedBeforePayday) {
      _openEyes();
    }
  }

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  void _fallAsleep() {
    if (_isSleeping) {
      return;
    }
    if (MediaQuery.disableAnimationsOf(context)) {
      unawaited(widget.onDayEnded());
      return;
    }
    setState(() {
      _isSleeping = true;
      _hasEndedDay = false;
      _isOpening = false;
      _dayBeforeSleep = widget.run.state.dayNumber;
      _billReminder = widget.billReminder;
      _isRestless =
          _billReminder != null ||
          conditionForStats(widget.run.state.stats) == CharacterCondition.stressed;
      _irisCenter = _sleeperCenterOrNull();
    });
    _progress.forward(from: 0);
  }

  void _followProgress() {
    if (!_hasEndedDay && _progress.value >= SleepTimeline.closedAt) {
      _hasEndedDay = true;
      unawaited(widget.onDayEnded());
    }
    if (!_isOpening && _progress.value >= SleepTimeline.openingAt) {
      setState(() => _isOpening = true);
    }
  }

  void _finishWhenCompleted(AnimationStatus status) {
    if (status.isCompleted) {
      setState(() => _isSleeping = false);
    }
  }

  void _skip() {
    if (_hasEndedDay) {
      _openEyes();
    }
  }

  void _openEyes() {
    if (_progress.value < SleepTimeline.openingAt) {
      _progress.forward(from: SleepTimeline.openingAt);
    }
  }

  Offset? _sleeperCenterOrNull() {
    final sleeper = _sleeperKey.currentContext?.findRenderObject();
    final screen = context.findRenderObject();
    if (sleeper is! RenderBox || screen is! RenderBox) {
      return null;
    }
    final center = screen.globalToLocal(sleeper.localToGlobal(sleeper.size.center(Offset.zero)));
    return Offset(center.dx.clamp(0, screen.size.width), center.dy.clamp(0, screen.size.height));
  }

  @override
  Widget build(BuildContext context) {
    final isWaitingForEnding = _isSleeping && !_isOpening && widget.run.state.hasEnded;
    return Stack(
      fit: StackFit.expand,
      children: [
        ExcludeFocus(
          excluding: _isSleeping,
          child: ExcludeSemantics(
            excluding: _isSleeping,
            child: isWaitingForEnding
                ? const SizedBox.expand()
                : widget.builder(context, (
                    onSleep: _fallAsleep,
                    isSleeping: _isSleeping,
                    sleeperKey: _sleeperKey,
                  )),
          ),
        ),
        if (_isSleeping)
          SleepOverlay(
            progress: _progress,
            irisCenter: _irisCenter,
            dayBeforeSleep: _dayBeforeSleep,
            daysPerRun: widget.daysPerRun,
            isPayday: widget.run.state.hasEnded,
            isRestless: _isRestless,
            billReminder: _billReminder,
            onSkip: _skip,
          ),
      ],
    );
  }
}
