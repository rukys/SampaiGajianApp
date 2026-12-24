import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/game_colors.dart';
import '../theme/game_motion.dart';
import '../theme/game_scene.dart';
import '../theme/game_theme_context.dart';

class SceneBackground extends StatelessWidget {
  const SceneBackground({super.key, required this.scene, required this.child});

  final GameScene scene;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    return Stack(
      fit: StackFit.expand,
      children: [
        AnimatedSwitcher(
          duration: context.motionDuration(GameMotion.sceneChange),
          switchInCurve: GameMotion.sceneChangeCurve,
          switchOutCurve: GameMotion.sceneChangeCurve,
          layoutBuilder: (currentChild, previousChildren) =>
              Stack(fit: StackFit.expand, children: [...previousChildren, ?currentChild]),
          child: CustomPaint(
            key: ValueKey(scene),
            painter: _ScenePainter(scene: scene, colors: colors),
          ),
        ),
        child,
      ],
    );
  }
}

class _ScenePainter extends CustomPainter {
  const _ScenePainter({required this.scene, required this.colors});

  final GameScene scene;
  final GameColors colors;

  static const _waveRowSpacing = 56.0;
  static const _waveLength = 64.0;
  static const _waveHeight = 6.0;
  static const _waveStrokeWidth = 4.0;
  static const _moonRadius = 34.0;
  static const _moonInset = 72.0;
  static const _moonBiteOffset = Offset(14, -10);
  static const _moonBiteRadius = 30.0;
  static const _nightStarRadius = 2.5;
  static const _nightStarPositions = [
    Offset(0.08, 0.06),
    Offset(0.28, 0.14),
    Offset(0.52, 0.05),
    Offset(0.18, 0.36),
    Offset(0.86, 0.28),
    Offset(0.66, 0.44),
    Offset(0.1, 0.66),
    Offset(0.92, 0.72),
    Offset(0.42, 0.86),
    Offset(0.74, 0.92),
  ];
  static const _rayCount = 16;
  static const _rayCenterHeightShare = 0.3;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = colors.backgroundFor(scene));
    switch (scene) {
      case GameScene.day:
        _paintWaves(canvas, size);
      case GameScene.night:
        _paintNightSky(canvas, size);
      case GameScene.ending:
        _paintRays(canvas, size);
      case GameScene.endingPlain:
        break;
    }
  }

  void _paintWaves(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = colors.sceneDayPattern
      ..style = PaintingStyle.stroke
      ..strokeWidth = _waveStrokeWidth
      ..strokeCap = StrokeCap.round;
    var rowIndex = 0;
    for (var y = _waveRowSpacing / 2; y < size.height; y += _waveRowSpacing) {
      final shift = rowIndex.isEven ? 0.0 : _waveLength / 2;
      final wave = Path()..moveTo(-_waveLength + shift, y);
      for (var x = -_waveLength + shift; x < size.width + _waveLength; x += _waveLength) {
        wave
          ..quadraticBezierTo(x + _waveLength / 4, y - _waveHeight, x + _waveLength / 2, y)
          ..quadraticBezierTo(x + _waveLength * 3 / 4, y + _waveHeight, x + _waveLength, y);
      }
      canvas.drawPath(wave, paint);
      rowIndex++;
    }
  }

  void _paintNightSky(Canvas canvas, Size size) {
    final starPaint = Paint()..color = colors.card;
    for (final position in _nightStarPositions) {
      canvas.drawCircle(
        Offset(position.dx * size.width, position.dy * size.height),
        _nightStarRadius,
        starPaint,
      );
    }
    final moonCenter = Offset(size.width - _moonInset, _moonInset);
    canvas
      ..drawCircle(moonCenter, _moonRadius, Paint()..color = colors.card)
      ..drawCircle(
        moonCenter + _moonBiteOffset,
        _moonBiteRadius,
        Paint()..color = colors.sceneNight,
      );
  }

  void _paintRays(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * _rayCenterHeightShare);
    final reach = size.longestSide * 2;
    final rayPaint = Paint()..color = colors.sceneEndingRay;
    const sweep = 2 * math.pi / _rayCount;
    for (var rayIndex = 0; rayIndex < _rayCount; rayIndex += 2) {
      final startAngle = rayIndex * sweep;
      final ray = Path()
        ..moveTo(center.dx, center.dy)
        ..lineTo(center.dx + reach * math.cos(startAngle), center.dy + reach * math.sin(startAngle))
        ..lineTo(
          center.dx + reach * math.cos(startAngle + sweep),
          center.dy + reach * math.sin(startAngle + sweep),
        )
        ..close();
      canvas.drawPath(ray, rayPaint);
    }
  }

  @override
  bool shouldRepaint(_ScenePainter oldDelegate) {
    return oldDelegate.scene != scene || oldDelegate.colors != colors;
  }
}
