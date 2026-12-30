import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../app/theme/game_theme_context.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'arriving_exchange.dart';
import 'chat_exchange.dart';

class ChatApp extends StatefulWidget {
  const ChatApp({
    super.key,
    required this.exchanges,
    required this.initialSeenCount,
    required this.isCovered,
    required this.onSeen,
  });

  final List<ChatExchange> exchanges;
  final int initialSeenCount;
  final bool isCovered;
  final ValueChanged<int> onSeen;

  @override
  State<ChatApp> createState() => _ChatAppState();
}

class _ChatAppState extends State<ChatApp> with SingleTickerProviderStateMixin {
  late final AnimationController _arrival;
  var _seenCount = 0;

  bool get _hasNewExchange => widget.exchanges.length > _seenCount;

  @override
  void initState() {
    super.initState();
    _seenCount = widget.initialSeenCount;
    _arrival = AnimationController(vsync: this, duration: ArrivingExchange.duration)
      ..addStatusListener(_markSeenWhenCompleted);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _playNewExchange();
  }

  @override
  void didUpdateWidget(ChatApp oldWidget) {
    super.didUpdateWidget(oldWidget);
    _seenCount = math.min(_seenCount, widget.exchanges.length);
    _playNewExchange();
  }

  @override
  void dispose() {
    _arrival.dispose();
    super.dispose();
  }

  void _playNewExchange() {
    if (!_hasNewExchange || _arrival.isAnimating) {
      return;
    }
    if (widget.isCovered) {
      _arrival.value = 0;
    } else if (MediaQuery.disableAnimationsOf(context)) {
      _markSeen();
    } else {
      _arrival.forward(from: 0);
    }
  }

  void _markSeenWhenCompleted(AnimationStatus status) {
    if (status.isCompleted) {
      setState(_markSeen);
    }
  }

  void _markSeen() {
    _seenCount = widget.exchanges.length;
    widget.onSeen(_seenCount);
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    final exchanges = widget.exchanges;
    if (exchanges.isEmpty) {
      return Text(
        AppLocalizations.of(context).chatEmpty,
        style: context.gameTypography.bodyMedium,
        textAlign: TextAlign.center,
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (index, exchange) in exchanges.indexed) ...[
          if (index > 0) SizedBox(height: spacing.medium),
          if (_hasNewExchange && index == exchanges.length - 1)
            ArrivingExchange(exchange: exchange, progress: _arrival)
          else ...[
            ContactMessageBubble(exchange: exchange),
            SizedBox(height: spacing.small),
            PlayerReplyBubble(exchange: exchange),
          ],
        ],
      ],
    );
  }
}
