import 'package:material_ui/material_ui.dart';

class EntranceMotion extends StatefulWidget {
  const EntranceMotion({
    super.key,
    required this.duration,
    required this.builder,
    this.delay = Duration.zero,
    this.curve = Curves.linear,
    this.isReady = true,
    this.onFinished,
    this.child,
  });

  final Duration duration;
  final Duration delay;
  final Curve curve;
  final bool isReady;
  final VoidCallback? onFinished;
  final ValueWidgetBuilder<double> builder;
  final Widget? child;

  @override
  State<EntranceMotion> createState() => _EntranceMotionState();
}

class _EntranceMotionState extends State<EntranceMotion> with SingleTickerProviderStateMixin {
  late final AnimationController _progress;
  late final Animation<double> _share;
  var _hasStarted = false;

  @override
  void initState() {
    super.initState();
    final total = widget.delay + widget.duration;
    _progress = AnimationController(vsync: this, duration: total)
      ..addStatusListener(_reportWhenFinished);
    _share = CurvedAnimation(
      parent: _progress,
      curve: Interval(widget.delay.inMilliseconds / total.inMilliseconds, 1, curve: widget.curve),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _startWhenReady();
  }

  @override
  void didUpdateWidget(EntranceMotion oldWidget) {
    super.didUpdateWidget(oldWidget);
    _startWhenReady();
  }

  void _startWhenReady() {
    if (_hasStarted || !widget.isReady) {
      return;
    }
    _hasStarted = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      _progress.value = 1;
    } else {
      _progress.forward();
    }
  }

  void _reportWhenFinished(AnimationStatus status) {
    if (status.isCompleted) {
      widget.onFinished?.call();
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
      valueListenable: _share,
      builder: widget.builder,
      child: widget.child,
    );
  }
}
