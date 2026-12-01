import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/domain/entities/menu_section_entity.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_item_tile.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_labels.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_palette.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_status.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_user_card.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/brand/app_logo.dart';

/// Menú lateral completo (escritorio): logo, secciones, opciones y pie.
class SideMenuSidebar extends StatelessWidget {
  const SideMenuSidebar({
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

  static const double width = 248;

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
      body = SideMenuSkeleton(palette: palette);
    } else if (hasError) {
      body = SideMenuLoadError(palette: palette, onRetry: onRetry);
    } else {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final section in sections) ...[
            if (section.code != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 14, 10, 6),
                child: Text(
                  SideMenuLabels.section(l10n, section.code!).toUpperCase(),
                  style: AppText.caption.copyWith(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.66,
                    color: palette.sectionText,
                  ),
                ),
              ),
            for (final item in section.items)
              Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: SideMenuItemTile(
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
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 24, 14, 18),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: user.role.isPlatform
                      ? AppLogo.admin(adminLabel: l10n.sideMenuAdminBadge)
                      : const AppLogo(size: 32),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: body,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 20),
                child: Column(
                  children: [
                    if (user.role.isPlatform)
                      SideMenuAdminNotice(palette: palette),
                    if (user.role.isPlatform && showAccount)
                      const SizedBox(height: 10),
                    if (showAccount)
                      SideMenuUserCard(
                        user: user,
                        palette: palette,
                        onLogout: onLogout,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
