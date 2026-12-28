import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/settings/game_settings.dart';
import '../core/settings/settings_providers.dart';
import '../l10n/generated/app_localizations.dart';
import 'router.dart';
import 'theme/app_theme.dart';
import 'widgets/game_feedback_scope.dart';

class SampaiGajianApp extends ConsumerWidget {
  const SampaiGajianApp({super.key});

  static const _indonesian = Locale('id');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textSize = ref.watch(settingsProvider).value?.textSize ?? TextSizeOption.normal;
    final onButtonPressed = ref.watch(buttonFeedbackProvider);
    final onStrongEvent = ref.watch(strongFeedbackProvider);
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      theme: buildAppTheme(),
      locale: _indonesian,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: ref.watch(routerProvider),
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        final mediaQuery = MediaQuery.of(context);
        final systemScale = mediaQuery.textScaler.scale(1);
        return MediaQuery(
          data: mediaQuery.copyWith(
            textScaler: TextScaler.linear(systemScale * textSize.scaleFactor),
          ),
          child: GameFeedbackScope(
            onButtonPressed: onButtonPressed,
            onStrongEvent: onStrongEvent,
            child: child ?? const SizedBox.shrink(),
          ),
        );
      },
    );
  }
}
