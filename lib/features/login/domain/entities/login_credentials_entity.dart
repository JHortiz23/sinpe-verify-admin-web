import 'package:sinpe_verify_admin_web/features/login/domain/value_objects/username.dart';

/// Datos que el usuario ingresa en la pantalla de inicio de sesión.
class LoginCredentialsEntity {
  final Username username;
  final String password;
  final bool rememberMe;

  const LoginCredentialsEntity({
    required this.username,
    required this.password,
    this.rememberMe = false,
  });
}
