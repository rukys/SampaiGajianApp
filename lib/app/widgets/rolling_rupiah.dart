import 'package:material_ui/material_ui.dart';

import '../formatting/rupiah_format.dart';
import '../theme/game_motion.dart';
import '../theme/game_theme_context.dart';

class RollingRupiah extends StatelessWidget {
  const RollingRupiah({
    super.key,
    required this.amountRupiah,
    required this.builder,
    this.startsAtZero = false,
  });

  final int amountRupiah;
  final bool startsAtZero;
  final Widget Function(BuildContext context, String amount) builder;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<int>(
      tween: IntTween(begin: startsAtZero ? 0 : null, end: amountRupiah),
      duration: context.motionDuration(GameMotion.moneyCount),
      curve: GameMotion.moneyCountCurve,
      builder: (context, shownRupiah, child) => builder(context, formatRupiah(shownRupiah)),
    );
  }
}
