import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_labels.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_palette.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_avatar.dart';

/// Pie del menú: usuario con sesión, su rol (y compañía) y botón de cerrar sesión.
class SideMenuUserCard extends StatelessWidget {
  const SideMenuUserCard({
    super.key,
    required this.user,
    required this.palette,
    required this.onLogout,
  });

  final AppUser user;
  final SideMenuPalette palette;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final role = SideMenuLabels.role(l10n, user.role);

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 4, 10),
      decoration: BoxDecoration(
        border: Border.all(color: palette.border),
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
      ),
      child: Row(
        children: [
          AppAvatar(
            initials: user.initials,
            size: 34,
            backgroundColor: palette.avatarBg,
            foregroundColor: palette.avatarFg,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.fullName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.body2.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: palette.footerTitle,
                  ),
                ),
                for (final line in [role, ?user.companyName])
                  Text(
                    line,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.caption.copyWith(color: palette.footerBody),
                  ),
              ],
            ),
          ),
          SideMenuLogoutButton(palette: palette, onLogout: onLogout),
        ],
      ),
    );
  }
}

/// Botón de ícono para cerrar sesión (también se usa en el menú colapsado).
class SideMenuLogoutButton extends StatelessWidget {
  const SideMenuLogoutButton({
    super.key,
    required this.palette,
    required this.onLogout,
  });

  final SideMenuPalette palette;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: AppLocalizations.of(context).sideMenuLogout,
      onPressed: onLogout,
      hoverColor: palette.itemHover,
      icon: Icon(LucideIcons.logOut, size: 18, color: palette.itemText),
    );
  }
}

/// Aviso del panel administrativo: no muestra datos personales de clientes (R6).
class SideMenuAdminNotice extends StatelessWidget {
  const SideMenuAdminNotice({super.key, required this.palette});

  final SideMenuPalette palette;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: palette.border),
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.sideMenuAdminEnvironmentTitle,
            style: AppText.body2.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: palette.footerTitle,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            l10n.sideMenuAdminEnvironmentBody,
            style: AppText.caption.copyWith(color: palette.footerBody),
          ),
        ],
      ),
    );
  }
}
