import 'package:sinpe_verify_admin_web/core/entities/license.dart';
import 'package:sinpe_verify_admin_web/core/utils/formatters.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/entities/follow_up_entity.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/labels/app_labels.dart';

/// Textos del dashboard que dependen de los datos (códigos → texto traducido).
abstract final class AdminDashboardLabels {
  /// Segunda línea de un seguimiento (ej. "Licencia Empresa vence en 12 días · 4 dic").
  static String followUp(
    AppLocalizations l10n,
    FollowUpEntity item,
    String locale,
  ) => switch (item) {
    LicenseExpiringFollowUp() => l10n.adminDashboardFollowUpLicenseExpiring(
      item.daysRemaining,
      AppLabels.licensePlan(l10n, item.plan),
      AppFormatters.shortDate(item.endsAt, locale),
    ),
    LicenseInactiveFollowUp(status: LicenseStatus.cancelled) =>
      l10n.adminDashboardFollowUpLicenseCancelled,
    LicenseInactiveFollowUp() => l10n.adminDashboardFollowUpLicenseExpired,
    BankConnectionFollowUp() => l10n.adminDashboardFollowUpBank(
      // En medio de la frase va en minúscula: "Conexión bancaria: autorización vencida".
      AppLabels.bankStatus(l10n, item.issue).toLowerCase(),
    ),
  };

  /// "Hoy 10:46" o "20 nov 16:00" (hora de Costa Rica).
  static String when(
    AppLocalizations l10n,
    DateTime date,
    DateTime now,
    String locale,
  ) => AppFormatters.isSameCostaRicaDay(date, now)
      ? l10n.adminDashboardActivityToday(AppFormatters.time(date, locale))
      : AppFormatters.shortDateTime(date, locale);
}
