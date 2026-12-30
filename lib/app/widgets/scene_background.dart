import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/game_colors.dart';
import '../theme/game_motion.dart';
import '../theme/game_scene.dart';
import '../theme/game_theme_context.dart';
import 'entrance_motion.dart';

class SceneBackground extends StatelessWidget {
  const SceneBackground({super.key, required this.scene, required this.child});

  final GameScene scene;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        AnimatedSwitcher(
          duration: context.motionDuration(GameMotion.sceneChange),
          switchInCurve: GameMotion.sceneChangeCurve,
          switchOutCurve: GameMotion.sceneChangeCurve,
          layoutBuilder: (currentChild, previousChildren) =>
              Stack(fit: StackFit.expand, children: [...previousChildren, ?currentChild]),
          child: switch (scene) {
            GameScene.day => const _DaySky(key: ValueKey(_DaySky), isNight: false),
            GameScene.night => const _DaySky(key: ValueKey(_DaySky), isNight: true),
            GameScene.ending => const _EndingRays(key: ValueKey(_EndingRays)),
            GameScene.endingPlain => ColoredBox(
              key: const ValueKey(ColoredBox),
              color: context.gameColors.backgroundFor(scene),
            ),
          },
        ),
        child,
      ],
    );
  }
}

class _DaySky extends StatelessWidget {
  const _DaySky({super.key, required this.isNight});

  final bool isNight;

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    return TweenAnimationBuilder<double>(
      tween: Tween(end: isNight ? 1 : 0),
      duration: context.motionDuration(GameMotion.nightfall),
      curve: GameMotion.nightfallCurve,
      builder: (context, nightShare, child) => CustomPaint(
        painter: _DaySkyPainter(
          nightShare: nightShare,
          colors: context.gameColors,
          topInset: MediaQuery.paddingOf(context).top + spacing.small,
          headerHeight: context.gameSizes.circleButton,
          maxContentWidth: spacing.maxContentWidth,
        ),
      ),
    );
  }
}

class _EndingRays extends StatelessWidget {
  const _EndingRays({super.key});

  @override
  Widget build(BuildContext context) {
    return EntranceMotion(
      duration: GameMotion.endingRaysTurn,
      curve: GameMotion.endingRaysTurnCurve,
      builder: (context, share, child) => CustomPaint(
        painter: _EndingRaysPainter(turnShare: share, colors: context.gameColors),
      ),
    );
  }
}

class _DaySkyPainter extends CustomPainter {
  const _DaySkyPainter({
    required this.nightShare,
    required this.colors,
    required this.topInset,
    required this.headerHeight,
    required this.maxContentWidth,
  });

  static const _waveRowSpacing = 56.0;
  static const _waveLength = 64.0;
  static const _waveHeight = 6.0;
  static const _waveStrokeWidth = 4.0;
  static const _moonRadius = 22.0;
  static const _moonColumnShare = 0.36;
  static const _moonRise = 160.0;
  static const _moonBiteOffset = Offset(9, -7);
  static const _moonBiteRadius = 19.0;
  static const _moonlitFrom = 0.4;
  static const _starRadius = 2.5;
  static const _firstStarAt = 0.5;
  static const _starFadeShare = 0.15;
  static const _starPositions = [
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

  final double nightShare;
  final GameColors colors;
  final double topInset;
  final double headerHeight;
  final double maxContentWidth;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = _skyColor);
    if (nightShare < 1) {
      _paintWaves(canvas, size);
    }
    if (nightShare > 0) {
      _paintStars(canvas, size);
      _paintMoon(canvas, size);
    }
  }

  Color get _skyColor {
    final stops = [colors.sceneDay, colors.sand, colors.accentDepth, colors.sceneNight];
    final position = nightShare * (stops.length - 1);
    final index = position.floor().clamp(0, stops.length - 2);
    return Color.lerp(stops[index], stops[index + 1], position - index) ?? stops[index];
  }

  void _paintWaves(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = colors.sceneDayPattern.withValues(alpha: 1 - nightShare)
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

  void _paintStars(Canvas canvas, Size size) {
    final launchGap = (1 - _firstStarAt - _starFadeShare) / _starPositions.length;
    for (final (index, position) in _starPositions.indexed) {
      final litShare = (nightShare - _firstStarAt - launchGap * index) / _starFadeShare;
      canvas.drawCircle(
        Offset(position.dx * size.width, position.dy * size.height),
        _starRadius,
        Paint()..color = colors.card.withValues(alpha: litShare.clamp(0, 1)),
      );
    }
  }

  void _paintMoon(Canvas canvas, Size size) {
    final litShare = ((nightShare - _moonlitFrom) / (1 - _moonlitFrom)).clamp(0.0, 1.0);
    final contentWidth = math.min(size.width, maxContentWidth);
    final center = Offset(
      (size.width - contentWidth) / 2 + contentWidth * _moonColumnShare,
      topInset + headerHeight / 2 + _moonRise * (1 - litShare),
    );
    final moon = Path.combine(
      PathOperation.difference,
      Path()..addOval(Rect.fromCircle(center: center, radius: _moonRadius)),
      Path()..addOval(Rect.fromCircle(center: center + _moonBiteOffset, radius: _moonBiteRadius)),
    );
    canvas.drawPath(moon, Paint()..color = colors.card.withValues(alpha: litShare));
  }

  @override
  bool shouldRepaint(_DaySkyPainter oldDelegate) {
    return oldDelegate.nightShare != nightShare ||
        oldDelegate.colors != colors ||
        oldDelegate.topInset != topInset ||
        oldDelegate.headerHeight != headerHeight ||
        oldDelegate.maxContentWidth != maxContentWidth;
  }
}

class _EndingRaysPainter extends CustomPainter {
  const _EndingRaysPainter({required this.turnShare, required this.colors});

  static const _rayCount = 16;
  static const _rayCenterHeightShare = 0.3;
  static const _openingTurn = math.pi / 3;

  final double turnShare;
  final GameColors colors;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = colors.sceneEnding);
    final center = Offset(size.width / 2, size.height * _rayCenterHeightShare);
    final reach = size.longestSide * 2;
    final rayPaint = Paint()..color = colors.sceneEndingRay;
    const sweep = 2 * math.pi / _rayCount;
    final turn = -_openingTurn * (1 - turnShare);
    for (var rayIndex = 0; rayIndex < _rayCount; rayIndex += 2) {
      final startAngle = turn + rayIndex * sweep;
      final start = center + Offset.fromDirection(startAngle, reach);
      final end = center + Offset.fromDirection(startAngle + sweep, reach);
      final ray = Path()
        ..moveTo(center.dx, center.dy)
        ..lineTo(start.dx, start.dy)
        ..lineTo(end.dx, end.dy)
        ..close();
      canvas.drawPath(ray, rayPaint);
    }
  }

  @override
  bool shouldRepaint(_EndingRaysPainter oldDelegate) {
    return oldDelegate.turnShare != turnShare || oldDelegate.colors != colors;
  }
}
