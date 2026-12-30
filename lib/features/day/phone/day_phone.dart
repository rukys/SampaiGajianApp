import 'package:material_ui/material_ui.dart';

import '../../../app/assets/svg_assets.dart';
import '../../../app/theme/game_motion.dart';
import '../../../app/theme/game_theme_context.dart';
import '../../../app/widgets/entrance_motion.dart';
import '../../../app/widgets/game_svg.dart';
import '../../../app/widgets/phone_app_tab.dart';
import '../../../app/widgets/phone_frame.dart';
import '../../../app/widgets/ringing_icon.dart';
import '../../../core/content/content_bundle.dart';
import '../../../core/engine/daily_action_rules.dart';
import '../../../core/engine/player_action.dart';
import '../../../core/session/active_run.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'calendar_app.dart';
import 'chat_app.dart';
import 'chat_exchange.dart';
import 'notifications_app.dart';
import 'plan_app.dart';
import 'settled_debts.dart';
import 'upcoming_plans.dart';
import 'wallet_app.dart';

enum PhoneApp { plan, chat, wallet, notifications, calendar }

class DayPhone extends StatefulWidget {
  const DayPhone({
    super.key,
    required this.run,
    required this.content,
    required this.isCovered,
    required this.onAction,
  });

  final ActiveRun run;
  final ContentBundle content;
  final bool isCovered;
  final ValueChanged<PlayerAction> onAction;

  @override
  State<DayPhone> createState() => _DayPhoneState();
}

class _DayPhoneState extends State<DayPhone> {
  var _selectedApp = PhoneApp.plan;
  var _seenChatCount = 0;
  var _rungNotificationCount = 0;
  var _ringNumber = 0;
  var _lastCrossedDay = 0;
  var _switchDirection = 1;
  final _stampedDebtNumbers = <int>{};

  void _openApp(PhoneApp app) {
    if (app == _selectedApp) {
      return;
    }
    if (_selectedApp == PhoneApp.wallet) {
      _rememberStampedDebts();
    }
    setState(() {
      _switchDirection = app.index > _selectedApp.index ? 1 : -1;
      _selectedApp = app;
    });
  }

  void _rememberStampedDebts() {
    _stampedDebtNumbers.addAll(
      debtsSettledToday(widget.run, widget.content).map((debt) => debt.debtNumber),
    );
  }

  @override
  void didUpdateWidget(DayPhone oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.run.state.dayNumber != oldWidget.run.state.dayNumber) {
      _seenChatCount = 0;
      _rungNotificationCount = 0;
    }
    if (!widget.isCovered) {
      _ringForNewNotifications();
    }
  }

  void _ringForNewNotifications() {
    final notificationCount = todayNotifications(
      widget.run,
      widget.content,
      AppLocalizations.of(context),
    ).length;
    if (notificationCount > _rungNotificationCount) {
      _ringNumber++;
    }
    _rungNotificationCount = notificationCount;
  }

  bool get _hasUnusedAction {
    final state = widget.run.state;
    final level = widget.content.levelOrNull(state.levelId);
    return level != null &&
        !hasUsedDailyAction(state) &&
        offeredDailyActions(state, level, widget.content).isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final iconSize = Size.square(context.gameSizes.appIcon);
    final run = widget.run;
    final content = widget.content;
    final notifications = todayNotifications(run, content, strings);
    final chatExchanges = todayChatExchanges(run, content);
    final isReadingChat = _selectedApp == PhoneApp.chat && !widget.isCovered;
    final unreadChatCount = isReadingChat ? 0 : chatExchanges.length - _seenChatCount;
    final daysPerRun = content.levelOrNull(run.state.levelId)?.daysPerRun ?? run.state.dayNumber;
    final apps = [
      for (final app in PhoneApp.values)
        switch (app) {
          PhoneApp.plan => PhoneAppTab(
            label: strings.appPlan,
            icon: GameSvg(assetPath: SvgAssets.plan, size: iconSize),
            badgeCount: _hasUnusedAction ? 1 : 0,
          ),
          PhoneApp.chat => PhoneAppTab(
            label: strings.appChat,
            icon: GameSvg(assetPath: SvgAssets.chat, size: iconSize),
            badgeCount: unreadChatCount,
          ),
          PhoneApp.wallet => PhoneAppTab(
            label: strings.appWallet,
            icon: GameSvg(assetPath: SvgAssets.wallet, size: iconSize),
          ),
          PhoneApp.notifications => PhoneAppTab(
            label: strings.appNotifications,
            icon: RingingIcon(
              ringNumber: _ringNumber,
              child: GameSvg(assetPath: SvgAssets.notifications, size: iconSize),
            ),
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
      onAppSelected: (index) => _openApp(PhoneApp.values[index]),
      child: EntranceMotion(
        key: ValueKey(_selectedApp),
        duration: GameMotion.phoneAppSwitch,
        curve: GameMotion.phoneAppSwitchCurve,
        builder: (context, share, child) => Opacity(
          opacity: share,
          child: Transform.translate(
            offset: Offset(context.gameSpacing.large * _switchDirection * (1 - share), 0),
            child: child,
          ),
        ),
        child: switch (_selectedApp) {
          PhoneApp.plan => PlanApp(
            state: run.state,
            content: content,
            onActionSelected: (actionId) =>
                widget.onAction(PlayerAction.dailyActionSelected(actionId: actionId)),
            onSavingsWithdrawn: () =>
                widget.onAction(const PlayerAction.goalSavingsWithdrawalRequested()),
          ),
          PhoneApp.chat => ChatApp(
            exchanges: chatExchanges,
            initialSeenCount: _seenChatCount,
            isCovered: widget.isCovered,
            onSeen: (seenCount) => _seenChatCount = seenCount,
          ),
          PhoneApp.wallet => WalletApp(
            run: run,
            content: content,
            stampedDebtNumbers: _stampedDebtNumbers,
            isCovered: widget.isCovered,
          ),
          PhoneApp.notifications => NotificationsApp(notifications: notifications),
          PhoneApp.calendar => CalendarApp(
            today: run.state.dayNumber,
            daysPerRun: daysPerRun,
            upcomingPlans: upcomingPlans(run.state, content),
            dueDays: {for (final debt in run.state.debtLedger.debts) debt.dueDay},
            isCrossingYesterday: _lastCrossedDay < run.state.dayNumber - 1,
            isCovered: widget.isCovered,
            onYesterdayCrossed: () => _lastCrossedDay = run.state.dayNumber - 1,
          ),
        },
      ),
    );
  }
}
