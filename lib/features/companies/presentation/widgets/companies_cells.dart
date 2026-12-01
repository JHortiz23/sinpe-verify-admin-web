import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/entities/license.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_entity.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/labels/app_labels.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_bank_status.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_status_pill.dart';

/// Piezas de una compañía que se repiten en la tabla y en las tarjetas.

/// "Activa" (verde) o "Suspendida" (rojo).
class CompanyStatusPill extends StatelessWidget {
  const CompanyStatusPill({super.key, required this.status});

  final CompanyStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return switch (status) {
      CompanyStatus.active => AppStatusPill(
        label: l10n.companiesStatusActive,
        tone: AppStatusTone.success,
      ),
      CompanyStatus.suspended => AppStatusPill(
        label: l10n.companiesStatusSuspended,
        tone: AppStatusTone.danger,
      ),
    };
  }
}

/// Estado de la licencia. Si vence en 30 días o menos: "Vence en 12 días"
/// en ámbar.
///
/// Con [withLabel] dice "Licencia activa" (para cuando no hay un encabezado
/// de columna que lo aclare, ej. junto al estado de la compañía).
class CompanyLicensePill extends StatelessWidget {
  const CompanyLicensePill({
    super.key,
    required this.company,
    required this.now,
    this.withLabel = false,
  });

  final CompanyEntity company;
  final DateTime now;
  final bool withLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (company.isLicenseExpiringSoon(now)) {
      return AppStatusPill(
        label: l10n.companiesLicenseExpiresIn(
          company.licenseDaysRemaining(now),
        ),
        tone: AppStatusTone.warning,
      );
    }
    return AppStatusPill(
      label: withLabel
          ? l10n.companiesLicensePillLabeled(
              AppLabels.licenseStatus(
                l10n,
                company.licenseStatus,
              ).toLowerCase(),
            )
          : AppLabels.licenseStatus(l10n, company.licenseStatus),
      tone: switch (company.licenseStatus) {
        LicenseStatus.active => AppStatusTone.success,
        LicenseStatus.suspended => AppStatusTone.neutral,
        LicenseStatus.expired ||
        LicenseStatus.cancelled => AppStatusTone.danger,
      },
    );
  }
}

/// Conexión bancaria, con la cantidad de locales si hay más de uno.
class CompanyBankStatus extends StatelessWidget {
  const CompanyBankStatus({super.key, required this.company});

  final CompanyEntity company;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppBankStatus(
      status: company.bankStatus,
      suffix: company.locationsCount > 1
          ? l10n.companiesBankLocations(company.locationsCount)
          : null,
    );
  }
}

/// Textos de las columnas que no son widgets.
abstract final class CompanyCellText {
  /// Fecha de vencimiento de la licencia ("4 dic", "15 mar 2027").
  static String expires(CompanyEntity company, DateTime now, String locale) =>
      AppLabels.shortDate(company.licenseEndsAt, now, locale);

  /// Última actividad ("Hace 3 min", "Ayer 12:00", "2 nov").
  static String activity(
    AppLocalizations l10n,
    CompanyEntity company,
    DateTime now,
    String locale,
  ) {
    final last = company.lastActivityAt;
    if (last == null) return l10n.companiesNoActivity;
    return AppLabels.relativeTime(l10n, last, now, locale);
  }
}

/// Estilo del código de compañía (SV-0142): cifras tabulares, gris.
TextStyle companyCodeStyle() => AppText.body2.copyWith(
  color: AppTheme.textSubtle,
  fontFeatures: const [FontFeature.tabularFigures()],
  letterSpacing: 0.2,
);
