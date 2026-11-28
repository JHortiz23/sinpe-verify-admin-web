/// Roles definidos en el SPEC (`users.role`).
enum UserRole {
  superAdmin,
  admin,
  employee;

  /// Convierte el valor de base de datos (`super_admin`, `admin`, `employee`).
  static UserRole fromDb(String value) => switch (value) {
        'super_admin' => UserRole.superAdmin,
        'admin' => UserRole.admin,
        'employee' => UserRole.employee,
        _ => throw FormatException('Unknown role: $value'),
      };

  /// El Super Admin usa el panel administrativo; los demás, el del comercio.
  bool get isPlatform => this == UserRole.superAdmin;
}

/// Permisos configurables por empleado (`users.perm_*`). Solo aplican a Empleado.
class UserPermissions {
  final bool history;
  final bool reports;
  final bool customers;
  final bool notes;

  const UserPermissions({
    this.history = true,
    this.reports = true,
    this.customers = true,
    this.notes = true,
  });

  static const all = UserPermissions();
}

/// Usuario con sesión iniciada.
class AppUser {
  final String id;
  final String username;
  final String fullName;
  final UserRole role;

  /// Nulo solo para Super Admin.
  final String? companyName;
  final UserPermissions permissions;

  /// `users.must_change_password`.
  final bool mustChangePassword;

  const AppUser({
    required this.id,
    required this.username,
    required this.fullName,
    required this.role,
    this.companyName,
    this.permissions = UserPermissions.all,
    this.mustChangePassword = false,
  });

  /// Iniciales para el avatar ("Rocío Sánchez" → "RS").
  String get initials {
    final parts = fullName.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    return parts.take(2).map((p) => p[0].toUpperCase()).join();
  }
}
