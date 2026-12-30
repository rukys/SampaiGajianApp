import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

class AmbientClock extends StatefulWidget {
  const AmbientClock({super.key, required this.isRunning, required this.builder});

  final bool isRunning;
  final Widget Function(BuildContext context, ValueListenable<double> seconds) builder;

  @override
  State<AmbientClock> createState() => _AmbientClockState();
}

class _AmbientClockState extends State<AmbientClock> with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  final _seconds = ValueNotifier<double>(0);
  var _secondsBeforeStart = 0.0;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker((elapsed) {
      _seconds.value =
          _secondsBeforeStart + elapsed.inMicroseconds / Duration.microsecondsPerSecond;
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _startOrStop();
  }

  @override
  void didUpdateWidget(AmbientClock oldWidget) {
    super.didUpdateWidget(oldWidget);
    _startOrStop();
  }

  void _startOrStop() {
    final shouldRun = widget.isRunning && !MediaQuery.disableAnimationsOf(context);
    if (shouldRun == _ticker.isActive) {
      return;
    }
    if (shouldRun) {
      _secondsBeforeStart = _seconds.value;
      _ticker.start();
    } else {
      _ticker.stop();
    }
  }

  @override
  void dispose() {
    _ticker.dispose();
    _seconds.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, _seconds);
}
