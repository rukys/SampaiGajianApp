import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

class HeightReporter extends SingleChildRenderObjectWidget {
  const HeightReporter({super.key, required this.height, required super.child});

  final ValueNotifier<double?> height;

  @override
  RenderObject createRenderObject(BuildContext context) => RenderHeightReporter(height);

  @override
  void updateRenderObject(BuildContext context, RenderHeightReporter renderObject) {
    renderObject.reportedHeight = height;
  }
}

class RenderHeightReporter extends RenderProxyBox {
  RenderHeightReporter(this.reportedHeight);

  ValueNotifier<double?> reportedHeight;

  @override
  void performLayout() {
    super.performLayout();
    final measuredHeight = size.height;
    if (reportedHeight.value == measuredHeight) {
      return;
    }
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (attached) {
        reportedHeight.value = measuredHeight;
      }
    });
  }
}
