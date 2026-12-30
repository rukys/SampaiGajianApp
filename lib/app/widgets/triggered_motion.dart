import 'package:material_ui/material_ui.dart';

class TriggeredMotion extends StatefulWidget {
  const TriggeredMotion({
    super.key,
    required this.trigger,
    required this.duration,
    required this.builder,
    this.child,
  });

  final Object trigger;
  final Duration duration;
  final ValueWidgetBuilder<double> builder;
  final Widget? child;

  @override
  State<TriggeredMotion> createState() => _TriggeredMotionState();
}

class _TriggeredMotionState extends State<TriggeredMotion> with SingleTickerProviderStateMixin {
  late final AnimationController _progress;

  @override
  void initState() {
    super.initState();
    _progress = AnimationController(vsync: this, duration: widget.duration, value: 1);
  }

  @override
  void didUpdateWidget(TriggeredMotion oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.trigger != oldWidget.trigger && !MediaQuery.disableAnimationsOf(context)) {
      _progress.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _progress,
      builder: widget.builder,
      child: widget.child,
    );
  }
}
