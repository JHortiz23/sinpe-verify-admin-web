import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';

/// Pestañas del detalle de compañía. [queryValue] es el valor de `?tab=` en
/// la URL (el dashboard enlaza directo a `license` y `bank_connections`).
enum CompanyDetailTab {
  summary('summary'),
  users('users'),
  bankConnections('bank_connections'),
  license('license'),
  activity('activity');

  const CompanyDetailTab(this.queryValue);

  final String queryValue;

  /// Pestaña de la URL; si no existe o falta, Resumen.
  static CompanyDetailTab fromQuery(String? value) => CompanyDetailTab.values
      .firstWhere((t) => t.queryValue == value, orElse: () => summary);

  String label(AppLocalizations l10n) => switch (this) {
    summary => l10n.companyDetailTabSummary,
    users => l10n.companyDetailTabUsers,
    bankConnections => l10n.companyDetailTabBank,
    license => l10n.companyDetailTabLicense,
    activity => l10n.companyDetailTabActivity,
  };
}
