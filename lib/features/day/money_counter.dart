import 'package:material_ui/material_ui.dart';

import '../../app/assets/svg_assets.dart';
import '../../app/formatting/rupiah_format.dart';
import '../../app/theme/game_motion.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/counter_pill.dart';
import '../../app/widgets/game_svg.dart';
import '../../app/widgets/rolling_rupiah.dart';
import '../../l10n/generated/app_localizations.dart';

const _rupiahPerCoin = 10000;
const maxFlyingCoins = 5;

int flyingCoinCountFor(int changeRupiah) {
  return (changeRupiah.abs() / _rupiahPerCoin).ceil().clamp(0, maxFlyingCoins);
}

class MoneyCounter extends StatefulWidget {
  const MoneyCounter({super.key, required this.moneyRupiah, required this.hasFlyingCoins});

  final int moneyRupiah;
  final bool hasFlyingCoins;

  @override
  State<MoneyCounter> createState() => _MoneyCounterState();
}

class _MoneyCounterState extends State<MoneyCounter> with SingleTickerProviderStateMixin {
  late final AnimationController _flight;
  var _changeRupiah = 0;

  @override
  void initState() {
    super.initState();
    _flight = AnimationController(vsync: this, duration: GameMotion.coinFlight, value: 1);
  }

  @override
  void didUpdateWidget(MoneyCounter oldWidget) {
    super.didUpdateWidget(oldWidget);
    final changeRupiah = widget.moneyRupiah - oldWidget.moneyRupiah;
    if (changeRupiah == 0) {
      return;
    }
    _changeRupiah = changeRupiah;
    if (widget.hasFlyingCoins && !MediaQuery.disableAnimationsOf(context)) {
      _flight.forward(from: 0);
    } else {
      _flight.value = 1;
    }
  }

  @override
  void dispose() {
    _flight.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final icon = GameSvg(
      assetPath: SvgAssets.money,
      size: Size.square(context.gameSizes.statusIcon),
    );
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(
          child: _FlyingCoins(flight: _flight, changeRupiah: _changeRupiah, coin: icon),
        ),
        RollingRupiah(
          amountRupiah: widget.moneyRupiah,
          builder: (context, amount) => CounterPill(
            text: amount,
            semanticLabel: strings.moneyCounterSemantics(formatRupiah(widget.moneyRupiah)),
            icon: icon,
          ),
        ),
      ],
    );
  }
}

class _FlyingCoins extends StatelessWidget {
  const _FlyingCoins({required this.flight, required this.changeRupiah, required this.coin});

  static const _launchGapShare = 0.1;
  static const _flightShare = 1 - _launchGapShare * (maxFlyingCoins - 1);
  static const _fadeShare = 0.3;
  static const _nearestReach = 48.0;
  static const _reachStep = 18.0;
  static const _throwHeight = 32.0;
  static const _fallDepth = 44.0;

  final Animation<double> flight;
  final int changeRupiah;
  final Widget coin;

  Offset _positionAt(double distanceShare, int coinIndex) {
    final reach = _nearestReach + _reachStep * coinIndex;
    final lift = 4 * distanceShare * (1 - distanceShare) * _throwHeight;
    final fall = distanceShare * distanceShare * _fallDepth;
    return Offset(-reach * distanceShare, fall - lift);
  }

  @override
  Widget build(BuildContext context) {
    final isIncoming = changeRupiah > 0;
    return IgnorePointer(
      child: ExcludeSemantics(
        child: AnimatedBuilder(
          animation: flight,
          builder: (context, child) {
            if (flight.isCompleted) {
              return const SizedBox.shrink();
            }
            return Stack(
              clipBehavior: Clip.none,
              children: [
                for (var index = 0; index < flyingCoinCountFor(changeRupiah); index++)
                  _coinAt(index, isIncoming: isIncoming),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _coinAt(int coinIndex, {required bool isIncoming}) {
    final launch = _launchGapShare * coinIndex;
    final elapsedShare = ((flight.value - launch) / _flightShare).clamp(0.0, 1.0);
    final distanceShare = isIncoming ? 1 - elapsedShare : elapsedShare;
    return Align(
      alignment: Alignment.centerLeft,
      child: Transform.translate(
        offset: _positionAt(distanceShare, coinIndex),
        child: Opacity(opacity: ((1 - distanceShare) / _fadeShare).clamp(0.0, 1.0), child: coin),
      ),
    );
  }
}
