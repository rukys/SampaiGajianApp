import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../app/theme/game_colors.dart';
import '../../app/theme/game_theme_context.dart';
import '../menu/city/city_panorama.dart';

class NightSky extends StatelessWidget {
  const NightSky({super.key, required this.nightShare, required this.child});

  static const _cityShadeOpacity = 0.75;
  static const _belowTheSun = Alignment(0, 0.4);

  final double nightShare;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final cityShade = colors.sceneNight.withValues(alpha: _cityShadeOpacity * (1 - nightShare));
    return CustomPaint(
      painter: _SkyPainter(
        nightShare: nightShare,
        colors: colors,
        orbRadius: context.gameSizes.sleepOrb / 2,
        outlineWidth: context.gameShapes.outlineThick,
      ),
      child: Column(
        children: [
          Expanded(
            child: Align(alignment: _belowTheSun, child: child),
          ),
          Opacity(
            opacity: _cityOpacityAt(nightShare),
            child: ColorFiltered(
              colorFilter: ColorFilter.mode(cityShade, BlendMode.srcATop),
              child: const CityPanorama(),
            ),
          ),
        ],
      ),
    );
  }

  static double _cityOpacityAt(double nightShare) {
    const appearedAt = 0.08;
    return (nightShare / appearedAt).clamp(0.0, 1.0);
  }
}

class _SkyPainter extends CustomPainter {
  const _SkyPainter({
    required this.nightShare,
    required this.colors,
    required this.orbRadius,
    required this.outlineWidth,
  });

  static const _horizonShare = 0.85;
  static const _orbitTopShare = 0.11;
  static const _orbitWidthShare = 0.4;
  static const _starsGoneAt = 0.5;
  static const _starRadius = 2.5;
  static const _starPositions = [
    Offset(0.08, 0.1),
    Offset(0.24, 0.22),
    Offset(0.46, 0.06),
    Offset(0.14, 0.42),
    Offset(0.88, 0.32),
    Offset(0.7, 0.18),
    Offset(0.06, 0.6),
    Offset(0.93, 0.56),
  ];
  static const _moonBiteShift = Offset(0.4, -0.3);
  static const _moonBiteScale = 0.88;
  static const _rayCount = 8;
  static const _rayStart = 1.3;
  static const _rayEnd = 1.6;

  final double nightShare;
  final GameColors colors;
  final double orbRadius;
  final double outlineWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final screen = Offset.zero & size;
    final sky = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        _blend([colors.sceneNight, colors.info, colors.sceneDay]),
        _blend([colors.sceneNight, colors.accent, colors.sand, colors.sceneDay]),
      ],
    );
    canvas.drawRect(screen, Paint()..shader = sky.createShader(screen));
    _paintStars(canvas, size);
    _paintMoon(canvas, _orbitPosition(size, turns: nightShare / 2));
    _paintSun(canvas, _orbitPosition(size, turns: (nightShare - 1) / 2));
  }

  Color _blend(List<Color> stops) {
    final position = nightShare * (stops.length - 1);
    final index = position.floor().clamp(0, stops.length - 2);
    return Color.lerp(stops[index], stops[index + 1], position - index) ?? stops[index];
  }

  Offset _orbitPosition(Size size, {required double turns}) {
    final horizon = size.height * _horizonShare;
    final angle = turns * 2 * math.pi;
    return Offset(
      size.width / 2 + math.sin(angle) * size.width * _orbitWidthShare,
      horizon - math.cos(angle) * (horizon - size.height * _orbitTopShare),
    );
  }

  void _paintStars(Canvas canvas, Size size) {
    final opacity = (1 - nightShare / _starsGoneAt).clamp(0.0, 1.0);
    final paint = Paint()..color = colors.card.withValues(alpha: opacity);
    for (final position in _starPositions) {
      canvas.drawCircle(
        Offset(position.dx * size.width, position.dy * size.height),
        _starRadius,
        paint,
      );
    }
  }

  void _paintMoon(Canvas canvas, Offset center) {
    final disc = Path()..addOval(Rect.fromCircle(center: center, radius: orbRadius));
    final bite = Path()
      ..addOval(
        Rect.fromCircle(
          center: center + _moonBiteShift * orbRadius,
          radius: orbRadius * _moonBiteScale,
        ),
      );
    canvas.drawPath(
      Path.combine(PathOperation.difference, disc, bite),
      Paint()..color = colors.card,
    );
  }

  void _paintSun(Canvas canvas, Offset center) {
    final outline = Paint()
      ..color = colors.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = outlineWidth
      ..strokeCap = StrokeCap.round;
    for (var rayIndex = 0; rayIndex < _rayCount; rayIndex++) {
      final direction = Offset.fromDirection(rayIndex * 2 * math.pi / _rayCount);
      canvas.drawLine(
        center + direction * (orbRadius * _rayStart),
        center + direction * (orbRadius * _rayEnd),
        outline,
      );
    }
    canvas
      ..drawCircle(center, orbRadius, Paint()..color = colors.primary)
      ..drawCircle(center, orbRadius, outline);
  }

  @override
  bool shouldRepaint(_SkyPainter oldDelegate) {
    return oldDelegate.nightShare != nightShare ||
        oldDelegate.colors != colors ||
        oldDelegate.orbRadius != orbRadius ||
        oldDelegate.outlineWidth != outlineWidth;
  }
}
