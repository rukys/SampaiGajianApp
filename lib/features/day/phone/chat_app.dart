import 'package:material_ui/material_ui.dart';

import '../../../app/assets/svg_assets.dart';
import '../../../app/theme/game_theme_context.dart';
import '../../../app/widgets/chat_bubble.dart';
import '../../../app/widgets/game_svg.dart';
import '../../../core/content/content_bundle.dart';
import '../../../core/engine/run_log_entry.dart';
import '../../../core/session/active_run.dart';
import '../../../l10n/generated/app_localizations.dart';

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

class ChatApp extends StatelessWidget {
  const ChatApp({super.key, required this.exchanges});

  final List<ChatExchange> exchanges;

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    if (exchanges.isEmpty) {
      return Text(
        AppLocalizations.of(context).chatEmpty,
        style: context.gameTypography.bodyMedium,
        textAlign: TextAlign.center,
      );
    }
    final avatarSize = Size.square(context.gameSizes.avatarSmall);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (index, exchange) in exchanges.indexed) ...[
          if (index > 0) SizedBox(height: spacing.medium),
          ChatBubble(
            text: exchange.message,
            sender: ChatSender.contact,
            senderName: exchange.contactName,
            avatar: switch (exchange.portrait) {
              final portrait? => GameSvg(
                assetPath: SvgAssets.illustration(portrait),
                size: avatarSize,
              ),
              null => null,
            },
          ),
          SizedBox(height: spacing.small),
          ChatBubble(text: exchange.reply, sender: ChatSender.player),
        ],
      ],
    );
  }
}
