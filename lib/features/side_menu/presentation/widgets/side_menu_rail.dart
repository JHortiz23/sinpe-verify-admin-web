import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/domain/entities/menu_section_entity.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_labels.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_palette.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_status.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_user_card.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/brand/app_logo.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_avatar.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_count_badge.dart';

/// Menú colapsado (tablet): solo íconos con su nombre en tooltip.
/// Las secciones se separan con una línea.
class SideMenuRail extends StatelessWidget {
  const SideMenuRail({
    super.key,
    required this.user,
    required this.sections,
    required this.activeItem,
    required this.isLoading,
    required this.hasError,
    required this.onSelect,
    required this.onRetry,
    required this.onLogout,
    this.showAccount = true,
  });

  static const double width = 76;

  final AppUser user;
  final List<MenuSectionEntity> sections;
  final MenuItemEntity? activeItem;
  final bool isLoading;
  final bool hasError;
  final ValueChanged<MenuItemEntity> onSelect;
  final VoidCallback onRetry;
  final VoidCallback onLogout;

  /// Si es falso, el menú no muestra el usuario ni "Cerrar sesión" porque
  /// ya están en la barra superior (debe haber un solo "Cerrar sesión").
  final bool showAccount;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = SideMenuPalette.forRole(user.role);

    final Widget body;
    if (isLoading) {
      body = SideMenuSkeleton(palette: palette, iconsOnly: true);
    } else if (hasError) {
      body = SideMenuLoadError(
        palette: palette,
        onRetry: onRetry,
        compact: true,
      );
    } else {
      body = Column(
        children: [
          for (var i = 0; i < sections.length; i++) ...[
            if (i > 0)
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 18,
                ),
                child: Divider(color: palette.border, height: 1),
              ),
            for (final item in sections[i].items)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: _RailItem(
                  item: item,
                  palette: palette,
                  isActive: identical(item, activeItem),
                  onTap: () => onSelect(item),
                ),
              ),
          ],
        ],
      );
    }

    return Semantics(
      container: true,
      label: l10n.sideMenuNavigationLabel,
      child: Container(
        width: width,
        decoration: BoxDecoration(
          color: palette.background,
          border: Border(right: BorderSide(color: palette.border)),
        ),
        child: SafeArea(
          right: false,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 24, bottom: 18),
                child: user.role.isPlatform
                    ? Column(
                        children: [
                          AppLogo.admin(
                            adminLabel: l10n.sideMenuAdminBadge,
                            showName: false,
                          ),
                          const SizedBox(height: 6),
                          AppAdminBadge(label: l10n.sideMenuAdminBadge),
                        ],
                      )
                    : const AppLogo(size: 32, showName: false),
              ),
              Expanded(child: SingleChildScrollView(child: body)),
              if (showAccount)
                Padding(
                  padding: const EdgeInsets.only(top: 12, bottom: 16),
                  child: Column(
                    children: [
                      Tooltip(
                        message:
                            '${user.fullName} · ${SideMenuLabels.role(l10n, user.role)}',
                        child: AppAvatar(
                          initials: user.initials,
                          size: 34,
                          backgroundColor: palette.avatarBg,
                          foregroundColor: palette.avatarFg,
                        ),
                      ),
                      const SizedBox(height: 6),
                      SideMenuLogoutButton(
                        palette: palette,
                        onLogout: onLogout,
                      ),
                    ],
                  ),
                )
              else
                const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _RailItem extends StatelessWidget {
  const _RailItem({
    required this.item,
    required this.palette,
    required this.isActive,
    required this.onTap,
  });

  final MenuItemEntity item;
  final SideMenuPalette palette;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final label = SideMenuLabels.item(AppLocalizations.of(context), item.code);
    final hasBadge = item.badgeCount != null && item.badgeCount! > 0;

    return Tooltip(
      message: label,
      preferBelow: false,
      waitDuration: const Duration(milliseconds: 300),
      child: Semantics(
        selected: isActive,
        button: true,
        label: label,
        excludeSemantics: true,
        child: Material(
          // Ver SideMenuItemTile: evita que la animación pase por tonos oscuros.
          color: isActive
              ? palette.itemActiveBg
              : palette.itemActiveBg.withValues(alpha: 0),
          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(AppTheme.radiusSm),
            // Ver SideMenuItemTile: nunca Colors.transparent (se pinta negro).
            hoverColor: isActive ? palette.itemActiveBg : palette.itemHover,
            highlightColor: palette.itemHover,
            splashColor: palette.itemActiveBg,
            focusColor: palette.itemHover,
            child: SizedBox(
              width: 48,
              height: 44,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  Icon(
                    SideMenuLabels.icon(item.code),
                    size: 20,
                    color: isActive ? palette.itemActiveText : palette.itemText,
                  ),
                  if (hasBadge)
                    Positioned(
                      top: 2,
                      right: 2,
                      child: AppCountBadge(
                        count: item.badgeCount!,
                        size: 18,
                        backgroundColor: palette.badgeBg,
                        foregroundColor: palette.badgeFg,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
