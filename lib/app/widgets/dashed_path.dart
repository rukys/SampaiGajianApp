import 'dart:ui';

Path dashedPath(Path source, {required double dashLength, required double gapLength}) {
  final dashed = Path();
  for (final metric in source.computeMetrics()) {
    var distance = 0.0;
    while (distance < metric.length) {
      final dashEnd = distance + dashLength;
      dashed.addPath(
        metric.extractPath(distance, dashEnd < metric.length ? dashEnd : metric.length),
        Offset.zero,
      );
      distance = dashEnd + gapLength;
    }
  }
  return dashed;
}
