import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/entities/platform_user_entity.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/buttons/app_secondary_button.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/navigation/app_overflow_menu_button.dart';

/// Qué hacer con cada acción de un usuario. La página decide (confirmar,
/// llamar al caso de uso, avisar).
class PlatformUserActionHandlers {
  const PlatformUserActionHandlers({
    required this.onEdit,
    required this.onResetPassword,
    required this.onRevokeSessions,
    required this.onToggleActive,
    required this.onOpenCompany,
  });

  final ValueChanged<PlatformUserEntity> onEdit;
  final ValueChanged<PlatformUserEntity> onResetPassword;
  final ValueChanged<PlatformUserEntity> onRevokeSessions;
  final ValueChanged<PlatformUserEntity> onToggleActive;
  final ValueChanged<PlatformUserEntity> onOpenCompany;
}

/// Botones "Editar", "Restablecer clave", "Revocar sesiones" y
/// "Desactivar" / "Activar". Con [compact] solo "Editar" + menú "⋯".
class PlatformUserActions extends StatelessWidget {
  const PlatformUserActions({
    super.key,
    required this.user,
    required this.handlers,
    this.compact = false,
    this.isBusy = false,
  });

  final PlatformUserEntity user;
  final PlatformUserActionHandlers handlers;
  final bool compact;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    VoidCallback? when(ValueChanged<PlatformUserEntity> action) =>
        isBusy ? null : () => action(user);
    final toggleLabel = user.isActive
        ? l10n.platformUsersActionDeactivate
        : l10n.platformUsersActionActivate;

    final edit = AppSecondaryButton(
      label: l10n.platformUsersActionEdit,
      small: true,
      onPressed: when(handlers.onEdit),
    );

    // Wrap: si un texto no cabe (otro idioma, zoom), baja de línea.
    if (compact) {
      return Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          edit,
          AppOverflowMenuButton(
            tooltip: l10n.platformUsersMoreActions,
            items: [
              AppOverflowMenuItem(
                label: l10n.platformUsersActionReset,
                icon: LucideIcons.keyRound,
                onPressed: () => handlers.onResetPassword(user),
              ),
              AppOverflowMenuItem(
                label: l10n.platformUsersActionRevoke,
                icon: LucideIcons.logOut,
                onPressed: () => handlers.onRevokeSessions(user),
              ),
              AppOverflowMenuItem(
                label: toggleLabel,
                icon: user.isActive ? LucideIcons.userX : LucideIcons.userCheck,
                destructive: user.isActive,
                onPressed: () => handlers.onToggleActive(user),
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
        edit,
        AppSecondaryButton(
          label: l10n.platformUsersActionReset,
          small: true,
          onPressed: when(handlers.onResetPassword),
        ),
        AppSecondaryButton(
          label: l10n.platformUsersActionRevoke,
          small: true,
          onPressed: when(handlers.onRevokeSessions),
        ),
        AppSecondaryButton(
          label: toggleLabel,
          small: true,
          destructive: user.isActive,
          onPressed: when(handlers.onToggleActive),
        ),
      ],
    );
  }
}
