import 'package:flutter/widgets.dart';
import 'package:sinpe_verify_admin_web/application/injector.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_entity.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_confirm_dialog.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_toast.dart';

/// Acciones destructivas sobre una compañía, iguales en el listado y en el
/// detalle: confirmación con la consecuencia concreta → caso de uso → aviso.
///
/// Devuelven `true` si la acción se hizo (para recargar los datos).
abstract final class CompanyStatusFlows {
  /// Suspende una compañía activa o reactiva una suspendida.
  /// [usersCount]: usuarios afectados (se menciona en la confirmación).
  static Future<bool> toggleStatus(
    BuildContext context,
    CompanyEntity company, {
    required int usersCount,
  }) async {
    final l10n = AppLocalizations.of(context);
    final suspend = company.isActive;

    final confirmed = await AppConfirmDialog.show(
      context,
      title: suspend
          ? l10n.companiesSuspendTitle(company.name)
          : l10n.companiesReactivateTitle(company.name),
      body: suspend
          ? l10n.companiesSuspendBody(usersCount, company.name)
          : l10n.companiesReactivateBody(usersCount),
      confirmLabel: suspend
          ? l10n.companiesSuspendConfirm
          : l10n.companiesReactivateConfirm,
      cancelLabel: l10n.commonCancel,
      destructive: suspend,
    );
    if (!confirmed || !context.mounted) return false;

    try {
      await Injector.changeCompanyStatusUseCase(company);
      if (context.mounted) {
        AppToast.show(
          context,
          suspend
              ? l10n.companiesSuspended(company.name)
              : l10n.companiesReactivated(company.name),
          kind: suspend ? AppToastKind.warning : AppToastKind.success,
        );
      }
      return true;
    } catch (_) {
      if (context.mounted) _showError(context);
      return false;
    }
  }

  /// Cierra las sesiones de todos los usuarios de la compañía.
  static Future<bool> revokeAccess(
    BuildContext context,
    CompanyEntity company, {
    required int usersCount,
  }) async {
    final l10n = AppLocalizations.of(context);

    final confirmed = await AppConfirmDialog.show(
      context,
      title: l10n.companiesRevokeTitle(company.name),
      body: l10n.companiesRevokeBody(usersCount, company.name),
      confirmLabel: l10n.companiesRevokeConfirm,
      cancelLabel: l10n.commonCancel,
      destructive: true,
    );
    if (!confirmed || !context.mounted) return false;

    try {
      final signedOut = await Injector.revokeCompanyAccessUseCase(company.id);
      if (context.mounted) {
        AppToast.show(context, l10n.companiesRevoked(signedOut, company.name));
      }
      return true;
    } catch (_) {
      if (context.mounted) _showError(context);
      return false;
    }
  }

  static void _showError(BuildContext context) => AppToast.show(
    context,
    AppLocalizations.of(context).companiesActionError,
    kind: AppToastKind.error,
  );
}
