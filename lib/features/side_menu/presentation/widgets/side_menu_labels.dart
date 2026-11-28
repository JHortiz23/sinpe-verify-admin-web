import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/domain/value_objects/menu_code.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';

/// Traduce los códigos que vienen de la base a textos e íconos de la UI.
///
/// Al agregar un módulo nuevo al menú: agregar su código aquí (texto, ícono
/// y, si va en la barra inferior móvil, su texto corto).
/// Un código desconocido se muestra tal cual y con un ícono genérico.
abstract final class SideMenuLabels {
  static String section(AppLocalizations l10n, MenuCode code) =>
      switch (code.value) {
        'operations' => l10n.sideMenuSectionOperations,
        'customers' => l10n.sideMenuSectionCustomers,
        'marketing' => l10n.sideMenuSectionMarketing,
        'management' => l10n.sideMenuSectionManagement,
        'companies' => l10n.sideMenuSectionCompanies,
        'users' => l10n.sideMenuSectionUsers,
        'platform' => l10n.sideMenuSectionPlatform,
        _ => code.value,
      };

  static String item(AppLocalizations l10n, MenuCode code) => switch (code.value) {
        'dashboard' || 'admin_dashboard' => l10n.sideMenuItemDashboard,
        'sinpe_verification' => l10n.sideMenuItemSinpeVerification,
        'history' => l10n.sideMenuItemHistory,
        'customer_directory' => l10n.sideMenuItemCustomerDirectory,
        'campaigns' => l10n.sideMenuItemCampaigns,
        'employees' => l10n.sideMenuItemEmployees,
        'reports' => l10n.sideMenuItemReports,
        'settings' || 'platform_settings' => l10n.sideMenuItemSettings,
        'company_list' => l10n.sideMenuItemCompanyList,
        'company_create' => l10n.sideMenuItemCompanyCreate,
        'platform_users' => l10n.sideMenuItemPlatformUsers,
        'licenses' => l10n.sideMenuItemLicenses,
        'platform_activity' => l10n.sideMenuItemPlatformActivity,
        _ => code.value,
      };

  /// Texto corto para la barra inferior en móvil.
  static String shortItem(AppLocalizations l10n, MenuCode code) =>
      switch (code.value) {
        'dashboard' || 'admin_dashboard' => l10n.sideMenuShortHome,
        'sinpe_verification' => l10n.sideMenuShortVerify,
        'customer_directory' => l10n.sideMenuShortCustomers,
        'company_list' => l10n.sideMenuShortCompanies,
        _ => item(l10n, code),
      };

  static IconData icon(MenuCode code) => switch (code.value) {
        'dashboard' || 'admin_dashboard' => LucideIcons.layoutDashboard,
        'sinpe_verification' => LucideIcons.circleCheck,
        'history' => LucideIcons.list,
        'customer_directory' || 'platform_users' => LucideIcons.users,
        'campaigns' => LucideIcons.megaphone,
        'employees' => LucideIcons.squareUser,
        'reports' => LucideIcons.fileText,
        'settings' || 'platform_settings' => LucideIcons.slidersHorizontal,
        'company_list' => LucideIcons.landmark,
        'company_create' => LucideIcons.plus,
        'licenses' => LucideIcons.keyRound,
        'platform_activity' => LucideIcons.activity,
        _ => LucideIcons.circle,
      };

  /// Ícono de la barra inferior en móvil (el inicio usa la casa, como el prototipo).
  static IconData bottomIcon(MenuCode code) => switch (code.value) {
        'dashboard' || 'admin_dashboard' => LucideIcons.house,
        _ => icon(code),
      };

  static String tag(AppLocalizations l10n, MenuCode code) => switch (code.value) {
        'phase_2' => l10n.sideMenuTagPhase2,
        _ => code.value,
      };

  static String role(AppLocalizations l10n, UserRole role) => switch (role) {
        UserRole.superAdmin => l10n.roleSuperAdmin,
        UserRole.admin => l10n.roleAdmin,
        UserRole.employee => l10n.roleEmployee,
      };
}
