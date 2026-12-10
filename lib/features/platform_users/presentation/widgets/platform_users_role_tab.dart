import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';

/// Pestañas de la pantalla de usuarios. [queryValue] es `?role=` en la URL.
enum PlatformUsersRoleTab {
  admins('admin', UserRole.admin),
  employees('employee', UserRole.employee);

  const PlatformUsersRoleTab(this.queryValue, this.role);

  final String queryValue;
  final UserRole role;

  /// Pestaña de la URL; si no existe o falta, Administradores.
  static PlatformUsersRoleTab fromQuery(String? value) => PlatformUsersRoleTab
      .values
      .firstWhere((t) => t.queryValue == value, orElse: () => admins);

  String label(AppLocalizations l10n) => switch (this) {
    admins => l10n.platformUsersTabAdmins,
    employees => l10n.platformUsersTabEmployees,
  };
}
