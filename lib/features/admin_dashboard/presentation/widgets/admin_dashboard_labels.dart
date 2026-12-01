import 'package:sinpe_verify_admin_web/core/utils/formatters.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/entities/follow_up_entity.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/value_objects/audit_action.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';

/// Textos del dashboard que dependen de los datos (códigos → texto traducido).
abstract final class AdminDashboardLabels {
  static String plan(AppLocalizations l10n, LicensePlan plan) => switch (plan) {
    LicensePlan.basic => l10n.commonLicensePlanBasic,
    LicensePlan.pro => l10n.commonLicensePlanPro,
    LicensePlan.enterprise => l10n.commonLicensePlanEnterprise,
  };

  static String bankIssue(AppLocalizations l10n, BankConnectionIssue issue) =>
      switch (issue) {
        BankConnectionIssue.expired => l10n.adminDashboardBankExpired,
        BankConnectionIssue.disconnected => l10n.adminDashboardBankDisconnected,
        BankConnectionIssue.syncError => l10n.adminDashboardBankSyncError,
        BankConnectionIssue.notConnected => l10n.adminDashboardBankNotConnected,
      };

  /// Segunda línea de un seguimiento (ej. "Licencia Empresa vence en 12 días · 4 dic").
  static String followUp(
    AppLocalizations l10n,
    FollowUpEntity item,
    String locale,
  ) => switch (item) {
    LicenseExpiringFollowUp() => l10n.adminDashboardFollowUpLicenseExpiring(
      item.daysRemaining,
      plan(l10n, item.plan),
      AppFormatters.shortDate(item.endsAt, locale),
    ),
    LicenseInactiveFollowUp(status: InactiveLicenseStatus.expired) =>
      l10n.adminDashboardFollowUpLicenseExpired,
    LicenseInactiveFollowUp(status: InactiveLicenseStatus.cancelled) =>
      l10n.adminDashboardFollowUpLicenseCancelled,
    BankConnectionFollowUp() => l10n.adminDashboardFollowUpBank(
      bankIssue(l10n, item.issue),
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
