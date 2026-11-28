import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/localization/app_localizations_setup.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/features/features.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';

void main() {
  runApp(const SinpeVerifyApp());
}

class SinpeVerifyApp extends StatelessWidget {
  const SinpeVerifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      theme: AppTheme.build(),
      localizationsDelegates: AppLocalizationsSetup.localizationsDelegates,
      supportedLocales: AppLocalizationsSetup.supportedLocales,
      // TODO: reemplazar por go_router cuando se definan las rutas.
      home: const LoginPage(),
    );
  }
}
