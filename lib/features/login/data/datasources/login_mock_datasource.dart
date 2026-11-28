import 'package:sinpe_verify_admin_web/features/login/data/models/app_user_model.dart';

abstract interface class LoginDataSource {
  /// Devuelve el usuario si usuario y contraseña coinciden; nulo si no.
  Future<AppUserModel?> login({required String username, required String password});
}

/// Datos de prueba mientras no exista backend. Contraseña de todos: `123`.
///
/// - `superadmin`: equipo de SINPE VERIFY (panel administrativo).
/// - `admin`: dueño del comercio, ve todos los locales.
/// - `empleado`: empleado de un local.
///
/// Se reemplazará por un datasource remoto que implemente [LoginDataSource].
class LoginMockDataSource implements LoginDataSource {
  const LoginMockDataSource();

  static const String _password = '123';

  static const Map<String, Map<String, dynamic>> _users = {
    'superadmin': {
      'id': 'u-super-1',
      'username': 'superadmin',
      'full_name': 'Equipo SINPE VERIFY',
      'role': 'super_admin',
      'company_name': null,
    },
    'admin': {
      'id': 'u-admin-1',
      'username': 'admin',
      'full_name': 'Rocío Sánchez',
      'role': 'admin',
      'company_name': 'Panadería La Esquina',
    },
    'empleado': {
      'id': 'u-employee-1',
      'username': 'empleado',
      'full_name': 'Ana Mora',
      'role': 'employee',
      'company_name': 'Panadería La Esquina',
      'perm_history': true,
      'perm_reports': true,
      'perm_customers': true,
      'perm_notes': true,
    },
  };

  @override
  Future<AppUserModel?> login({required String username, required String password}) async {
    // Simula la latencia de red.
    await Future<void>.delayed(const Duration(milliseconds: 400));
    final json = _users[username];
    if (json == null || password != _password) return null;
    return AppUserModel.fromJson(json);
  }
}
