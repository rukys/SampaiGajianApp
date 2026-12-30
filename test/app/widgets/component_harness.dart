import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sampai_gajian/app/theme/app_theme.dart';
import 'package:sampai_gajian/l10n/generated/app_localizations.dart';

Widget componentApp(Widget child) {
  return MaterialApp(
    theme: buildAppTheme(),
    locale: const Locale('id'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(
      body: Center(child: SingleChildScrollView(child: child)),
    ),
  );
}

Future<void> pumpComponent(WidgetTester tester, Widget child) async {
  await tester.pumpWidget(componentApp(child));
  await tester.pumpAndSettle();
}
