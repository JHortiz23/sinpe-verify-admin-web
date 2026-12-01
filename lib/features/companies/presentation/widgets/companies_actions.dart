import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_entity.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/buttons/app_secondary_button.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/navigation/app_overflow_menu_button.dart';

/// Qué hacer con cada acción de una compañía. La página decide (confirmar,
/// llamar al caso de uso, avisar).
class CompanyActionHandlers {
  const CompanyActionHandlers({
    required this.onView,
    required this.onToggleStatus,
    required this.onRevokeAccess,
  });

  final ValueChanged<CompanyEntity> onView;

  /// Suspender si está activa; reactivar si está suspendida.
  final ValueChanged<CompanyEntity> onToggleStatus;
  final ValueChanged<CompanyEntity> onRevokeAccess;
}

/// Botones "Ver", "Suspender"/"Reactivar" y "Revocar accesos".
///
/// Con [compact] solo se ve "Ver" y las otras dos van en el menú "⋯"
/// (tabla en pantallas medianas).
class CompanyActions extends StatelessWidget {
  const CompanyActions({
    super.key,
    required this.company,
    required this.handlers,
    this.compact = false,
    this.isBusy = false,
  });

  final CompanyEntity company;
  final CompanyActionHandlers handlers;
  final bool compact;

  /// Mientras se procesa una acción de esta compañía, los botones se desactivan.
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final suspendLabel = company.isActive
        ? l10n.companiesActionSuspend
        : l10n.companiesActionReactivate;

    final view = AppSecondaryButton(
      label: l10n.companiesActionView,
      small: true,
      onPressed: () => handlers.onView(company),
    );

    // Wrap (no Row): si el texto no cabe (otro idioma, zoom del navegador),
    // el botón siguiente baja de línea en lugar de desbordarse.
    if (compact) {
      return Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          view,
          AppOverflowMenuButton(
            tooltip: l10n.companiesMoreActions,
            items: [
              AppOverflowMenuItem(
                label: suspendLabel,
                icon: company.isActive
                    ? LucideIcons.ban
                    : LucideIcons.rotateCcw,
                destructive: company.isActive,
                onPressed: () => handlers.onToggleStatus(company),
              ),
              AppOverflowMenuItem(
                label: l10n.companiesActionRevoke,
                icon: LucideIcons.logOut,
                onPressed: () => handlers.onRevokeAccess(company),
              ),
            ],
          ),
        ],
      );
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        view,
        AppSecondaryButton(
          label: suspendLabel,
          small: true,
          destructive: company.isActive,
          onPressed: isBusy ? null : () => handlers.onToggleStatus(company),
        ),
        AppSecondaryButton(
          label: l10n.companiesActionRevoke,
          small: true,
          onPressed: isBusy ? null : () => handlers.onRevokeAccess(company),
        ),
      ],
    );
  }
}
