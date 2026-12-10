import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/core/entities/license.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/labels/app_labels.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_status_pill.dart';

/// Estado de una licencia como pastilla. Si está activa y vence en 30 días
/// o menos: "Vence en 12 días" en ámbar. Colores como el prototipo: Activa
/// verde, Cancelada gris, Vencida y Suspendida rojo.
///
/// Con [withLabel] dice "Licencia activa" (para cuando no hay un encabezado
/// de columna que lo aclare, ej. junto al estado de la compañía).
class AppLicensePill extends StatelessWidget {
  const AppLicensePill({
    super.key,
    required this.status,
    required this.daysRemaining,
    this.withLabel = false,
  });

  final LicenseStatus status;

  /// Días hasta el vencimiento (ver `AppFormatters.daysUntil`).
  final int daysRemaining;
  final bool withLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (status.expiresSoon(daysRemaining)) {
      return AppStatusPill(
        label: l10n.commonLicenseExpiresIn(daysRemaining),
        tone: AppStatusTone.warning,
      );
    }
    final label = AppLabels.licenseStatus(l10n, status);
    return AppStatusPill(
      label: withLabel
          ? l10n.commonLicensePillLabeled(label.toLowerCase())
          : label,
      tone: switch (status) {
        LicenseStatus.active => AppStatusTone.success,
        LicenseStatus.cancelled => AppStatusTone.neutral,
        LicenseStatus.expired ||
        LicenseStatus.suspended => AppStatusTone.danger,
      },
    );
  }
}
