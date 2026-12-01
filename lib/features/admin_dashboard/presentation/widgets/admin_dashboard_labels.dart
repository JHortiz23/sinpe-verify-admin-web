import 'package:sinpe_verify_admin_web/core/entities/license.dart';
import 'package:sinpe_verify_admin_web/core/utils/formatters.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/entities/follow_up_entity.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/value_objects/audit_action.dart';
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

  /// Nombre de una acción de auditoría. Si el código es nuevo y la app aún no
  /// lo conoce, muestra un texto genérico.
  static String auditAction(AppLocalizations l10n, AuditAction action) =>
      switch (action) {
        AuditAction.login => l10n.auditActionLogin,
        AuditAction.companyCreated => l10n.auditActionCompanyCreated,
        AuditAction.companySuspended => l10n.auditActionCompanySuspended,
        AuditAction.companyReactivated => l10n.auditActionCompanyReactivated,
        AuditAction.accessRevoked => l10n.auditActionAccessRevoked,
        AuditAction.userCreated => l10n.auditActionUserCreated,
        AuditAction.passwordReset => l10n.auditActionPasswordReset,
        AuditAction.licenseUpdated => l10n.auditActionLicenseUpdated,
        AuditAction.licenseExpired => l10n.auditActionLicenseExpired,
        _ => l10n.auditActionOther,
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
