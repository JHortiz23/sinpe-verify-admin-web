import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';

/// Colores del menú según el panel: claro (comercio) u oscuro (Super Admin).
class SideMenuPalette {
  final bool isDark;
  final Color background;
  final Color border;
  final Color itemText;
  final Color itemActiveText;
  final Color itemActiveBg;
  final Color itemHover;
  final Color sectionText;
  final Color badgeBg;
  final Color badgeFg;
  final Color tagBg;
  final Color tagFg;
  final Color footerTitle;
  final Color footerBody;
  final Color avatarBg;
  final Color avatarFg;

  const SideMenuPalette._({
    required this.isDark,
    required this.background,
    required this.border,
    required this.itemText,
    required this.itemActiveText,
    required this.itemActiveBg,
    required this.itemHover,
    required this.sectionText,
    required this.badgeBg,
    required this.badgeFg,
    required this.tagBg,
    required this.tagFg,
    required this.footerTitle,
    required this.footerBody,
    required this.avatarBg,
    required this.avatarFg,
  });

  static const light = SideMenuPalette._(
    isDark: false,
    background: AppTheme.surface,
    border: AppTheme.border,
    itemText: AppTheme.menuText,
    itemActiveText: AppTheme.menuActiveText,
    itemActiveBg: AppTheme.menuActiveBg,
    itemHover: AppTheme.menuHover,
    sectionText: AppTheme.menuSectionText,
    badgeBg: AppTheme.primary,
    badgeFg: AppTheme.surface,
    tagBg: AppTheme.menuTagBg,
    tagFg: AppTheme.menuSectionText,
    footerTitle: AppTheme.text,
    footerBody: AppTheme.textMuted,
    avatarBg: AppTheme.menuActiveBg,
    avatarFg: AppTheme.menuActiveText,
  );

  static const dark = SideMenuPalette._(
    isDark: true,
    background: AppTheme.adminSidebar,
    border: AppTheme.adminSidebarActive,
    itemText: AppTheme.adminSidebarText,
    itemActiveText: AppTheme.surface,
    itemActiveBg: AppTheme.adminSidebarActive,
    itemHover: AppTheme.adminSidebarHover,
    sectionText: AppTheme.adminSidebarSectionText,
    badgeBg: AppTheme.adminAccent,
    badgeFg: AppTheme.adminSidebar,
    tagBg: AppTheme.adminSidebarActive,
    tagFg: AppTheme.adminSidebarText,
    footerTitle: AppTheme.adminSidebarTextStrong,
    footerBody: AppTheme.adminSidebarMuted,
    avatarBg: AppTheme.adminSidebarActive,
    avatarFg: AppTheme.adminAccent,
  );

  static SideMenuPalette forRole(UserRole role) =>
      role.isPlatform ? dark : light;
}
