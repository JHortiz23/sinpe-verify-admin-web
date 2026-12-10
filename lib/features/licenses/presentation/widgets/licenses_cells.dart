import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/entities/license.dart';
import 'package:sinpe_verify_admin_web/features/licenses/domain/entities/license_entity.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/buttons/app_link_button.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/buttons/app_secondary_button.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_license_pill.dart';

/// Piezas de una licencia que se repiten en la tabla y en las tarjetas.

/// Qué hacer con cada acción. La página decide (confirmar, renovar, avisar).
class LicenseActionHandlers {
  const LicenseActionHandlers({
    required this.onRenew,
    required this.onEdit,
    required this.onOpenCompany,
  });

  final ValueChanged<LicenseEntity> onRenew;

  /// Abre el detalle de la compañía en la pestaña Licencia.
  final ValueChanged<LicenseEntity> onEdit;
  final ValueChanged<LicenseEntity> onOpenCompany;
}

/// Estado de la licencia ("Vence en 12 días" en ámbar si toca).
class LicenseStatusPill extends StatelessWidget {
  const LicenseStatusPill({
    super.key,
    required this.license,
    required this.now,
  });

  final LicenseEntity license;
  final DateTime now;

  @override
  Widget build(BuildContext context) => AppLicensePill(
    status: license.status,
    daysRemaining: license.daysRemaining(now),
  );
}

/// Días restantes: rojo si venció, ámbar si vence en 30 días o menos,
/// gris si falta más. Una licencia cancelada no tiene días restantes.
class LicenseRemainingText extends StatelessWidget {
  const LicenseRemainingText({
    super.key,
    required this.license,
    required this.now,
  });

  final LicenseEntity license;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final days = license.daysRemaining(now);
    final base = AppText.body2;

    if (license.status == LicenseStatus.cancelled) {
      return Text(
        l10n.licensesNoRemaining,
        style: base.copyWith(color: AppTheme.textSubtle),
      );
    }
    if (days < 0) {
      return Text(
        l10n.licensesExpiredAgo(-days),
        style: base.copyWith(
          color: AppTheme.alertFg,
          fontWeight: FontWeight.w500,
        ),
      );
    }
    final soon = license.expiresSoon(now);
    return Text(
      l10n.licensesDaysLeft(days),
      style: base.copyWith(
        color: soon ? AppTheme.pendingFg : AppTheme.textSubtle,
        fontWeight: soon ? FontWeight.w500 : FontWeight.w400,
      ),
    );
  }
}

/// "Renovar" y "Editar".
class LicenseActions extends StatelessWidget {
  const LicenseActions({
    super.key,
    required this.license,
    required this.handlers,
    required this.isBusy,
  });

  final LicenseEntity license;
  final LicenseActionHandlers handlers;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Wrap: si un texto no cabe (otro idioma, zoom), baja de línea.
    return Wrap(
      spacing: 4,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        AppSecondaryButton(
          label: l10n.licensesActionRenew,
          small: true,
          onPressed: isBusy ? null : () => handlers.onRenew(license),
        ),
        AppLinkButton(
          label: l10n.licensesActionEdit,
          showArrow: false,
          onPressed: () => handlers.onEdit(license),
        ),
      ],
    );
  }
}

/// Nombre de la compañía tocable: abre su detalle.
class LicenseCompanyName extends StatefulWidget {
  const LicenseCompanyName({
    super.key,
    required this.name,
    required this.onTap,
  });

  final String name;
  final VoidCallback onTap;

  @override
  State<LicenseCompanyName> createState() => _LicenseCompanyNameState();
}

class _LicenseCompanyNameState extends State<LicenseCompanyName> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: Text(
            widget.name,
            style: AppText.body2.copyWith(
              fontWeight: FontWeight.w600,
              color: _hovered ? AppTheme.primary : AppTheme.text,
            ),
          ),
        ),
      ),
    );
  }
}
