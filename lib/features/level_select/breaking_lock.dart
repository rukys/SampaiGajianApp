import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../app/assets/svg_assets.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/game_svg.dart';

const lockBreaksAt = 0.45;

double lockShakeAt(double share) {
  const swingCount = 4;
  const widestSwing = 5.0;
  if (share <= 0 || share >= lockBreaksAt) {
    return 0;
  }
  final shaken = share / lockBreaksAt;
  return math.sin(shaken * swingCount * 2 * math.pi) * widestSwing * shaken;
}

double unlockedShareAt(double share) {
  return ((share - lockBreaksAt) / (1 - lockBreaksAt)).clamp(0.0, 1.0);
}

class BreakingLock extends StatelessWidget {
  const BreakingLock({super.key, required this.brokenShare});

  static const _flyDistance = Offset(1.3, 1.1);
  static const _liftShare = 1.6;
  static const _spin = math.pi / 3;

  final double brokenShare;

  @override
  Widget build(BuildContext context) {
    final size = context.gameSizes.appIcon;
    final lock = GameSvg(assetPath: SvgAssets.lock, size: Size.square(size));
    final fallen = _flyDistance.dy * brokenShare * brokenShare * 2 - _liftShare * brokenShare;
    return IgnorePointer(
      child: ExcludeSemantics(
        child: SizedBox.square(
          dimension: size,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              for (final side in const [-1.0, 1.0])
                Transform.translate(
                  offset: Offset(side * _flyDistance.dx * brokenShare, fallen) * size,
                  child: Transform.rotate(
                    angle: side * _spin * brokenShare,
                    child: Opacity(
                      opacity: 1 - brokenShare,
                      child: ClipPath(
                        clipper: _LockHalfClipper(isLeft: side < 0),
                        child: lock,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LockHalfClipper extends CustomClipper<Path> {
  const _LockHalfClipper({required this.isLeft});

  static const _crackPoints = [
    Offset(0.5, 0),
    Offset(0.44, 0.3),
    Offset(0.58, 0.5),
    Offset(0.42, 0.72),
    Offset(0.52, 1),
  ];

  final bool isLeft;

  @override
  Path getClip(Size size) {
    final edge = isLeft ? 0.0 : size.width;
    final path = Path()..moveTo(edge, 0);
    for (final point in _crackPoints) {
      path.lineTo(point.dx * size.width, point.dy * size.height);
    }
    return path
      ..lineTo(edge, size.height)
      ..close();
  }

  @override
  bool shouldReclip(_LockHalfClipper oldClipper) => oldClipper.isLeft != isLeft;
}
