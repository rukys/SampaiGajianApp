import 'package:material_ui/material_ui.dart';

import '../../../app/assets/svg_assets.dart';
import '../../../app/theme/game_theme_context.dart';
import '../../../app/widgets/game_svg.dart';
import '../../../app/widgets/phone_app_tab.dart';
import '../../../app/widgets/phone_frame.dart';
import '../../../core/content/content_bundle.dart';
import '../../../core/session/active_run.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'calendar_app.dart';
import 'chat_app.dart';
import 'notifications_app.dart';
import 'wallet_app.dart';

enum PhoneApp { chat, wallet, notifications, calendar }

class DayPhone extends StatefulWidget {
  const DayPhone({super.key, required this.run, required this.content});

  final ActiveRun run;
  final ContentBundle content;

  @override
  State<DayPhone> createState() => _DayPhoneState();
}

class _DayPhoneState extends State<DayPhone> {
  var _selectedApp = PhoneApp.wallet;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final iconSize = Size.square(context.gameSizes.appIcon);
    final run = widget.run;
    final content = widget.content;
    final notifications = todayNotifications(run, content, strings);
    final daysPerRun = content.levelOrNull(run.state.levelId)?.daysPerRun ?? run.state.dayNumber;
    final apps = [
      for (final app in PhoneApp.values)
        switch (app) {
          PhoneApp.chat => PhoneAppTab(
            label: strings.appChat,
            icon: GameSvg(assetPath: SvgAssets.chat, size: iconSize),
          ),
          PhoneApp.wallet => PhoneAppTab(
            label: strings.appWallet,
            icon: GameSvg(assetPath: SvgAssets.wallet, size: iconSize),
          ),
          PhoneApp.notifications => PhoneAppTab(
            label: strings.appNotifications,
            icon: GameSvg(assetPath: SvgAssets.notifications, size: iconSize),
            badgeCount: notifications.length,
          ),
          PhoneApp.calendar => PhoneAppTab(
            label: strings.appCalendar,
            icon: GameSvg(assetPath: SvgAssets.calendar, size: iconSize),
          ),
        },
    ];
    return PhoneFrame(
      apps: apps,
      selectedIndex: _selectedApp.index,
      onAppSelected: (index) => setState(() => _selectedApp = PhoneApp.values[index]),
      child: switch (_selectedApp) {
        PhoneApp.chat => ChatApp(exchanges: todayChatExchanges(run, content)),
        PhoneApp.wallet => WalletApp(run: run, content: content),
        PhoneApp.notifications => NotificationsApp(notifications: notifications),
        PhoneApp.calendar => CalendarApp(
          today: run.state.dayNumber,
          daysPerRun: daysPerRun,
          dueDays: {for (final debt in run.state.debtLedger.debts) debt.dueDay},
        ),
      },
    );
  }
}
