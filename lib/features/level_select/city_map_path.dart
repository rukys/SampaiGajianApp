import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../app/assets/svg_assets.dart';
import '../../app/theme/game_motion.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/character_avatar.dart';
import '../../app/widgets/dashed_path.dart';
import '../../app/widgets/game_svg.dart';

const _roadSideInset = 0.25;

typedef MapLandmarks = ({String upper, String lower});

typedef MapWalker = ({String portrait, Animation<double> share, bool isGoingUp});

Path _roadPath(Size size, {required bool isLeftToRight}) {
  final leftX = size.width * _roadSideInset;
  final rightX = size.width * (1 - _roadSideInset);
  final startX = isLeftToRight ? leftX : rightX;
  final endX = isLeftToRight ? rightX : leftX;
  return Path()
    ..moveTo(startX, 0)
    ..cubicTo(startX, size.height / 2, endX, size.height / 2, endX, size.height);
}

class CityMapPath extends StatelessWidget {
  const CityMapPath({
    super.key,
    required this.isLeftToRight,
    required this.landmarks,
    this.hasPassingAngkot = false,
    this.walker,
  });

  final bool isLeftToRight;
  final MapLandmarks landmarks;
  final bool hasPassingAngkot;
  final MapWalker? walker;

  @override
  Widget build(BuildContext context) {
    final shapes = context.gameShapes;
    final landmarkSize = Size.square(context.gameSizes.mapLandmark);
    return ExcludeSemantics(
      child: SizedBox(
        height: context.gameSizes.levelNode,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: _RoadPainter(
                  color: context.gameColors.ink,
                  thickness: shapes.outlineThick,
                  dashLength: shapes.dashLength,
                  gapLength: shapes.dashGap,
                  isLeftToRight: isLeftToRight,
                ),
              ),
            ),
            Align(
              alignment: isLeftToRight ? Alignment.topRight : Alignment.topLeft,
              child: GameSvg(assetPath: landmarks.upper, size: landmarkSize),
            ),
            Align(
              alignment: isLeftToRight ? Alignment.bottomLeft : Alignment.bottomRight,
              child: GameSvg(assetPath: landmarks.lower, size: landmarkSize),
            ),
            if (hasPassingAngkot) _PassingAngkot(isLeftToRight: isLeftToRight),
            if (walker case final walker?)
              _WalkingCharacter(walker: walker, isLeftToRight: isLeftToRight),
          ],
        ),
      ),
    );
  }
}

class _PassingAngkot extends StatelessWidget {
  const _PassingAngkot({required this.isLeftToRight});

  static const _fadeShare = 0.15;

  final bool isLeftToRight;

  @override
  Widget build(BuildContext context) {
    final diameter = context.gameSizes.mapVehicle;
    final angkot = GameSvg(assetPath: SvgAssets.angkot, size: Size.square(diameter));
    return LayoutBuilder(
      builder: (context, constraints) {
        final road = _roadPath(constraints.biggest, isLeftToRight: isLeftToRight);
        final metric = road.computeMetrics().first;
        return TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: context.motionDuration(GameMotion.angkotPass),
          curve: GameMotion.angkotPassCurve,
          builder: (context, share, child) {
            final position = metric.getTangentForOffset(metric.length * share)?.position;
            if (position == null || share == 1) {
              return const SizedBox.shrink();
            }
            final distanceToEnd = share < 0.5 ? share : 1 - share;
            return Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  left: position.dx - diameter / 2,
                  top: position.dy - diameter / 2,
                  child: Opacity(
                    opacity: (distanceToEnd / _fadeShare).clamp(0, 1),
                    child: Transform.flip(flipX: !isLeftToRight, child: child),
                  ),
                ),
              ],
            );
          },
          child: angkot,
        );
      },
    );
  }
}

class _WalkingCharacter extends StatelessWidget {
  const _WalkingCharacter({required this.walker, required this.isLeftToRight});

  static const _stepCount = 4;
  static const _stepHeight = 8.0;

  final MapWalker walker;
  final bool isLeftToRight;

  @override
  Widget build(BuildContext context) {
    final diameter = context.gameSizes.mapVehicle;
    return LayoutBuilder(
      builder: (context, constraints) {
        final road = _roadPath(constraints.biggest, isLeftToRight: isLeftToRight);
        final metric = road.computeMetrics().first;
        return AnimatedBuilder(
          animation: walker.share,
          builder: (context, child) {
            final share = walker.share.value;
            if (share <= 0 || share >= 1) {
              return const SizedBox.shrink();
            }
            final roadShare = walker.isGoingUp ? 1 - share : share;
            final position =
                metric.getTangentForOffset(metric.length * roadShare)?.position ?? Offset.zero;
            final step = math.sin(share * _stepCount * math.pi).abs() * _stepHeight;
            return Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  left: position.dx - diameter / 2,
                  top: position.dy - diameter / 2 - step,
                  child: CharacterAvatar(portrait: walker.portrait, diameter: diameter),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _RoadPainter extends CustomPainter {
  const _RoadPainter({
    required this.color,
    required this.thickness,
    required this.dashLength,
    required this.gapLength,
    required this.isLeftToRight,
  });

  final Color color;
  final double thickness;
  final double dashLength;
  final double gapLength;
  final bool isLeftToRight;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = thickness
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(
      dashedPath(
        _roadPath(size, isLeftToRight: isLeftToRight),
        dashLength: dashLength,
        gapLength: gapLength,
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(_RoadPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.thickness != thickness ||
        oldDelegate.dashLength != dashLength ||
        oldDelegate.gapLength != gapLength ||
        oldDelegate.isLeftToRight != isLeftToRight;
  }
}
