import 'package:sinpe_verify_admin_web/core/entities/bank_connection_status.dart';
import 'package:sinpe_verify_admin_web/core/entities/license.dart';
import 'package:sinpe_verify_admin_web/core/utils/formatters.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/audit_action.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';

/// Textos traducidos de valores que usan varias features (planes, estados,
/// fechas relativas). Un solo lugar para que se lean igual en toda la app.
abstract final class AppLabels {
  static String licensePlan(AppLocalizations l10n, LicensePlan plan) =>
      switch (plan) {
        LicensePlan.basic => l10n.commonLicensePlanBasic,
        LicensePlan.pro => l10n.commonLicensePlanPro,
        LicensePlan.enterprise => l10n.commonLicensePlanEnterprise,
      };

  static String licenseStatus(AppLocalizations l10n, LicenseStatus status) =>
      switch (status) {
        LicenseStatus.active => l10n.commonLicenseStatusActive,
        LicenseStatus.suspended => l10n.commonLicenseStatusSuspended,
        LicenseStatus.expired => l10n.commonLicenseStatusExpired,
        LicenseStatus.cancelled => l10n.commonLicenseStatusCancelled,
      };

  /// "Conectada", "Autorización vencida"…
  static String bankStatus(
    AppLocalizations l10n,
    BankConnectionStatus status,
  ) => switch (status) {
    BankConnectionStatus.connected => l10n.commonBankConnected,
    BankConnectionStatus.syncError => l10n.commonBankSyncError,
    BankConnectionStatus.expired => l10n.commonBankExpired,
    BankConnectionStatus.disconnected => l10n.commonBankDisconnected,
    BankConnectionStatus.notConnected => l10n.commonBankNotConnected,
  };

  /// Fecha corta; agrega el año solo si no es el año en curso
  /// ("4 dic" / "15 mar 2027").
  static String shortDate(DateTime date, DateTime now, String locale) {
    final sameYear =
        AppFormatters.toCostaRica(date).year ==
        AppFormatters.toCostaRica(now).year;
    final text = AppFormatters.shortDate(date, locale);
    return sameYear ? text : '$text ${AppFormatters.toCostaRica(date).year}';
  }

  /// Cuándo pasó algo, en relación con ahora: "Ahora", "Hace 3 min",
  /// "Hoy 07:10", "Ayer 12:00" o la fecha ("2 nov").
  static String relativeTime(
    AppLocalizations l10n,
    DateTime date,
    DateTime now,
    String locale,
  ) {
    final diff = now.difference(date);
    if (!diff.isNegative && diff.inMinutes < 1) return l10n.commonRelativeNow;
    if (!diff.isNegative && diff.inMinutes < 60) {
      return l10n.commonRelativeMinutes(diff.inMinutes);
    }
    final time = AppFormatters.time(date, locale);
    if (AppFormatters.isSameCostaRicaDay(date, now)) {
      return l10n.commonRelativeToday(time);
    }
    if (AppFormatters.isSameCostaRicaDay(
      date,
      now.subtract(const Duration(days: 1)),
    )) {
      return l10n.commonRelativeYesterday(time);
    }
    return shortDate(date, now, locale);
  }

  /// Fecha y hora exactas (auditoría): "Hoy 10:46", "20 nov 16:00" o, si
  /// no es del año en curso, "20 nov 2025 16:00".
  static String dateTime(
    AppLocalizations l10n,
    DateTime date,
    DateTime now,
    String locale,
  ) {
    final time = AppFormatters.time(date, locale);
    if (AppFormatters.isSameCostaRicaDay(date, now)) {
      return l10n.commonRelativeToday(time);
    }
    return '${shortDate(date, now, locale)} $time';
  }

  /// Igual que [relativeTime] pero para ir a mitad de frase:
  /// "Último acceso hace 3 min", "Conectada · ayer 18:20".
  static String relativeTimeInline(
    AppLocalizations l10n,
    DateTime date,
    DateTime now,
    String locale,
  ) {
    final text = relativeTime(l10n, date, now, locale);
    return text.isEmpty ? text : text[0].toLowerCase() + text.substring(1);
  }

  /// Nombre de una acción de auditoría. Si el código es nuevo y la app aún
  /// no lo conoce, muestra un texto genérico.
  static String auditAction(AppLocalizations l10n, AuditAction action) =>
      switch (action) {
        AuditAction.login => l10n.auditActionLogin,
        AuditAction.companyCreated => l10n.auditActionCompanyCreated,
        AuditAction.companySuspended => l10n.auditActionCompanySuspended,
        AuditAction.companyReactivated => l10n.auditActionCompanyReactivated,
        AuditAction.accessRevoked => l10n.auditActionAccessRevoked,
        AuditAction.userCreated => l10n.auditActionUserCreated,
        AuditAction.userUpdated => l10n.auditActionUserUpdated,
        AuditAction.sessionsRevoked => l10n.auditActionSessionsRevoked,
        AuditAction.userActivated => l10n.auditActionUserActivated,
        AuditAction.userDeactivated => l10n.auditActionUserDeactivated,
        AuditAction.passwordReset => l10n.auditActionPasswordReset,
        AuditAction.licenseUpdated => l10n.auditActionLicenseUpdated,
        AuditAction.licenseRenewed => l10n.auditActionLicenseRenewed,
        AuditAction.licenseCancelled => l10n.auditActionLicenseCancelled,
        AuditAction.licenseExpired => l10n.auditActionLicenseExpired,
        AuditAction.settingsUpdated => l10n.auditActionSettingsUpdated,
        AuditAction.bankReconnectRequested =>
          l10n.auditActionBankReconnectRequested,
        _ => l10n.auditActionOther,
      };
}
