import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/utils/formatters.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';

/// Título "Panel administrativo" y la fecha de hoy.
class AdminDashboardHeader extends StatelessWidget {
  const AdminDashboardHeader({super.key, required this.today});

  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final date = AppFormatters.pattern(
      today,
      l10n.adminDashboardDatePattern,
      locale,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        Semantics(
          header: true,
          child: Text(
            l10n.adminDashboardTitle,
            style: AppText.h1.copyWith(fontSize: context.isMobile ? 22 : 28),
          ),
        ),
        Text(
          l10n.adminDashboardSubtitle(date),
          style: AppText.body2.copyWith(color: AppTheme.textSubtle),
        ),
      ],
    );
  }
}
