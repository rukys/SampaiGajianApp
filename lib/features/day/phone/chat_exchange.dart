import 'package:material_ui/material_ui.dart';

import '../../../app/assets/svg_assets.dart';
import '../../../app/theme/game_theme_context.dart';
import '../../../app/widgets/chat_bubble.dart';
import '../../../app/widgets/game_svg.dart';
import '../../../core/content/content_bundle.dart';
import '../../../core/engine/run_log_entry.dart';
import '../../../core/session/active_run.dart';

typedef ChatExchange = ({String contactName, String? portrait, String message, String reply});

List<ChatExchange> todayChatExchanges(ActiveRun run, ContentBundle content) {
  final dayNumber = run.state.dayNumber;
  return [
    for (final entry in run.logEntries.whereType<ChoiceMade>())
      if (entry.dayNumber == dayNumber) ?_exchangeOrNull(entry, content),
  ];
}

ChatExchange? _exchangeOrNull(ChoiceMade entry, ContentBundle content) {
  final card = content.eventCardOrNull(entry.eventId);
  final npcId = card?.npcId;
  if (card == null || npcId == null) {
    return null;
  }
  final character = content.city?.characterOrNull(npcId);
  final choices = card.choices;
  return (
    contactName: character?.name ?? npcId,
    portrait: character?.portrait,
    message: card.text,
    reply: entry.choiceIndex < choices.length ? choices[entry.choiceIndex].label : '',
  );
}

class ContactMessageBubble extends StatelessWidget {
  const ContactMessageBubble({super.key, required this.exchange});

  final ChatExchange exchange;

  @override
  Widget build(BuildContext context) {
    return ChatBubble(
      text: exchange.message,
      sender: ChatSender.contact,
      senderName: exchange.contactName,
      avatar: _avatarOrNull(context, exchange),
    );
  }
}

class ContactTypingBubble extends StatelessWidget {
  const ContactTypingBubble({super.key, required this.exchange, required this.dots});

  final ChatExchange exchange;
  final Widget dots;

  @override
  Widget build(BuildContext context) {
    return ChatBubble.typing(dots: dots, avatar: _avatarOrNull(context, exchange));
  }
}

class PlayerReplyBubble extends StatelessWidget {
  const PlayerReplyBubble({super.key, required this.exchange});

  final ChatExchange exchange;

  @override
  Widget build(BuildContext context) {
    return ChatBubble(text: exchange.reply, sender: ChatSender.player);
  }
}

Widget? _avatarOrNull(BuildContext context, ChatExchange exchange) {
  final portrait = exchange.portrait;
  if (portrait == null) {
    return null;
  }
  return GameSvg(
    assetPath: SvgAssets.illustration(portrait),
    size: Size.square(context.gameSizes.avatarSmall),
  );
}
