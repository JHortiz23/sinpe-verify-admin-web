import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/domain/entities/menu_section_entity.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_item_tile.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_labels.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_palette.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_status.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_user_card.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_count_badge.dart';

/// Navegación en móvil (como el prototipo): barra inferior con las opciones
/// principales (`showInBottomNav`) y "Más" con el resto y cerrar sesión.
class SideMenuBottomNav extends StatelessWidget {
  const SideMenuBottomNav({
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

  /// Máximo de opciones directas; la quinta posición es "Más".
  static const int maxDirectItems = 4;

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
    // La barra inferior siempre es clara, en ambos paneles (como el prototipo).
    const palette = SideMenuPalette.light;

    final all = sections.allItems;
    final direct = all
        .where((i) => i.showInBottomNav)
        .take(maxDirectItems)
        .toList();
    final more = all.where((i) => !direct.contains(i)).toList();
    final moreIsActive = activeItem != null && more.contains(activeItem);

    final Widget content;
    if (isLoading) {
      content = const SizedBox.shrink();
    } else if (hasError) {
      content = Center(
        child: SideMenuLoadError(
          palette: palette,
          onRetry: onRetry,
          compact: true,
        ),
      );
    } else {
      content = Row(
        children: [
          for (final item in direct)
            Expanded(
              child: _BottomNavButton(
                icon: SideMenuLabels.bottomIcon(item.code),
                label: SideMenuLabels.shortItem(l10n, item.code),
                badgeCount: item.badgeCount,
                isActive: identical(item, activeItem),
                onTap: () => onSelect(item),
              ),
            ),
          Expanded(
            child: _BottomNavButton(
              icon: LucideIcons.ellipsis,
              label: l10n.sideMenuMore,
              isActive: moreIsActive,
              onTap: () => _showMoreSheet(context, more),
            ),
          ),
        ],
      );
    }

    return Semantics(
      container: true,
      label: l10n.sideMenuNavigationLabel,
      child: Container(
        decoration: const BoxDecoration(
          color: AppTheme.surface,
          border: Border(top: BorderSide(color: AppTheme.border)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(height: 72, child: content),
        ),
      ),
    );
  }

  void _showMoreSheet(BuildContext context, List<MenuItemEntity> items) {
    final l10n = AppLocalizations.of(context);
    const palette = SideMenuPalette.light;

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppTheme.surface,
      isScrollControlled: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 480),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetContext) {
        void close() => Navigator.of(sheetContext).pop();

        return SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.85,
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(10, 0, 10, 8),
                    child: Text(l10n.sideMenuMoreTitle, style: AppText.h3),
                  ),
                  for (final item in items)
                    SideMenuItemTile(
                      item: item,
                      palette: palette,
                      height: 48,
                      isActive: identical(item, activeItem),
                      onTap: () {
                        close();
                        onSelect(item);
                      },
                    ),
                  if (showAccount) ...[
                    const SizedBox(height: 12),
                    SideMenuUserCard(
                      user: user,
                      palette: palette,
                      onLogout: () {
                        close();
                        onLogout();
                      },
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _BottomNavButton extends StatelessWidget {
  const _BottomNavButton({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
    this.badgeCount,
  });

  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  final int? badgeCount;

  @override
  Widget build(BuildContext context) {
    final color = isActive ? AppTheme.menuActiveText : AppTheme.menuSectionText;
    final hasBadge = badgeCount != null && badgeCount! > 0;

    return Semantics(
      selected: isActive,
      button: true,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        highlightColor: AppTheme.menuHover,
        splashColor: AppTheme.menuActiveBg,
        hoverColor: AppTheme.menuHover,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 48,
              height: 30,
              decoration: BoxDecoration(
                color: isActive
                    ? AppTheme.menuActiveBg
                    : AppTheme.menuActiveBg.withValues(alpha: 0),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  Icon(icon, size: 20, color: color),
                  if (hasBadge)
                    Positioned(
                      top: -4,
                      right: 2,
                      child: AppCountBadge(count: badgeCount!, size: 18),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppText.caption.copyWith(
                fontSize: 11,
                color: color,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
