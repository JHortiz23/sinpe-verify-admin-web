/// Roles definidos en el SPEC (`users.role`).
enum UserRole { superAdmin, admin, employee }

/// Resultado de un inicio de sesión exitoso.
class LoginResultEntity {
  final String userId;
  final String fullName;
  final UserRole role;

  /// Si es verdadero, el usuario debe cambiar su contraseña temporal
  /// antes de poder usar la app (`users.must_change_password`).
  final bool mustChangePassword;

  const LoginResultEntity({
    required this.userId,
    required this.fullName,
    required this.role,
    required this.mustChangePassword,
  });
}
