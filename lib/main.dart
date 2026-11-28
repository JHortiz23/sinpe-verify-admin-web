import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:sinpe_verify_admin_web/application/localization/app_localizations_setup.dart';
import 'package:sinpe_verify_admin_web/application/routes/routes.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';

void main() {
  // URLs limpias en web (/login en lugar de /#/login).
  usePathUrlStrategy();
  runApp(const SinpeVerifyApp());
}

class SinpeVerifyApp extends StatelessWidget {
  const SinpeVerifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      theme: AppTheme.build(),
      localizationsDelegates: AppLocalizationsSetup.localizationsDelegates,
      supportedLocales: AppLocalizationsSetup.supportedLocales,
      routerConfig: AppRouter.router,
    );
  }
}
