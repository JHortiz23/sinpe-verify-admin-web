import 'package:sinpe_verify_admin_web/core/mock/platform_mock_db.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/data/models/platform_user_model.dart';

/// El servidor rechazó la acción (HTTP 409 / 422). [code]:
/// `username_taken` o `user_limit` (con [maxUsers]).
class PlatformUsersConflictException implements Exception {
  const PlatformUsersConflictException(this.code, {this.maxUsers});

  final String code;
  final int? maxUsers;

  @override
  String toString() => 'PlatformUsersConflictException($code)';
}

/// El usuario o la compañía no existen (HTTP 404).
class PlatformUsersNotFoundException implements Exception {
  const PlatformUsersNotFoundException(this.id);

  final String id;

  @override
  String toString() => 'PlatformUsersNotFoundException($id)';
}

abstract interface class PlatformUsersDataSource {
  /// [role]: `admin` o `employee`. [query]: nombre, usuario, correo o compañía.
  Future<PlatformUserListModel> getUsers({required String role, String? query});

  /// `[{id, name}]` de las compañías.
  Future<List<Map<String, dynamic>>> getCompanyOptions();

  /// [body]: `full_name`, `email`, `username`, `role`, `company_id`.
  /// Devuelve la contraseña temporal.
  Future<String> createUser(Map<String, dynamic> body);

  Future<void> updateUser(String userId, Map<String, dynamic> body);

  /// Devuelve la contraseña temporal nueva.
  Future<String> resetPassword(String userId);

  Future<void> setActive(String userId, bool active);

  Future<void> revokeSessions(String userId);
}

/// Usuarios de los comercios, leídos de [PlatformMockDb] (la misma base que
/// usa el detalle de compañía). Cada acción queda en la auditoría.
///
/// Se reemplazará por un datasource remoto con la misma forma de JSON.
class PlatformUsersMockDataSource implements PlatformUsersDataSource {
  const PlatformUsersMockDataSource({this.now});

  /// Momento de referencia (para pruebas). Por defecto, ahora.
  final DateTime Function()? now;

  static const Duration _delay = Duration(milliseconds: 450);

  DateTime get _now => (now ?? DateTime.now)().toUtc();

  List<Map<String, dynamic>> get _companies => PlatformMockDb.companies(_now);

  @override
  Future<PlatformUserListModel> getUsers({
    required String role,
    String? query,
  }) async {
    await Future<void>.delayed(_delay);
    final q = PlatformMockDb.fold(query ?? '');
    final all = [
      for (final c in _companies)
        for (final u in PlatformMockDb.usersOf(c))
          {...u, 'company_id': c['id'], 'company_name': c['name']},
    ];
    bool matches(Map<String, dynamic> u) =>
        q.isEmpty ||
        [
          u['full_name'],
          u['username'],
          u['email'],
          u['company_name'],
        ].whereType<String>().any((v) => PlatformMockDb.fold(v).contains(q));

    final items = all.where((u) => u['role'] == role && matches(u)).toList()
      ..sort(
        (a, b) =>
            (a['full_name'] as String).compareTo(b['full_name'] as String),
      );

    return PlatformUserListModel.fromJson({
      'items': items,
      'admins_count': all.where((u) => u['role'] == 'admin').length,
      'employees_count': all.where((u) => u['role'] == 'employee').length,
    });
  }

  @override
  Future<List<Map<String, dynamic>>> getCompanyOptions() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return [
      for (final c in _companies) {'id': c['id'], 'name': c['name']},
    ]..sort((a, b) => (a['name'] as String).compareTo(b['name'] as String));
  }

  @override
  Future<String> createUser(Map<String, dynamic> body) async {
    await Future<void>.delayed(_delay);
    final company = _company(body['company_id'] as String);
    final username = body['username'] as String;
    if (PlatformMockDb.takenUsernames(_now).contains(username)) {
      throw const PlatformUsersConflictException('username_taken');
    }
    _checkUserLimit(company);

    final user = <String, dynamic>{
      'id': 'u-${PlatformMockDb.nextNumber()}',
      'full_name': body['full_name'],
      'email': body['email'],
      'username': username,
      'role': body['role'],
      'status': 'active',
      'must_change_password': true,
      'last_access_at': null,
      'location_ids': _defaultLocations(company, body['role'] as String),
    };
    PlatformMockDb.usersOf(company).add(user);
    PlatformMockDb.log(company, 'user.created', [
      body['full_name'] as String,
      company['name'] as String,
    ], _now);
    return PlatformMockDb.temporaryPassword();
  }

  @override
  Future<void> updateUser(String userId, Map<String, dynamic> body) async {
    await Future<void>.delayed(_delay);
    final (company, user) = _find(userId);
    final username = body['username'] as String;
    if (username != user['username'] &&
        PlatformMockDb.takenUsernames(_now).contains(username)) {
      throw const PlatformUsersConflictException('username_taken');
    }

    var target = company;
    if (body['company_id'] != company['id']) {
      // Reasignar: la compañía nueva debe tener cupo si el usuario está activo.
      target = _company(body['company_id'] as String);
      if (user['status'] == 'active') _checkUserLimit(target);
    }
    final moved = !identical(target, company);
    final roleChanged = user['role'] != body['role'];
    user
      ..['full_name'] = body['full_name']
      ..['email'] = body['email']
      ..['username'] = username
      ..['role'] = body['role'];
    if (moved) {
      PlatformMockDb.usersOf(company).remove(user);
      PlatformMockDb.usersOf(target).add(user);
    }
    // Con otra compañía u otro rol, los locales asignados se recalculan.
    if (moved || roleChanged) {
      user['location_ids'] = _defaultLocations(target, body['role'] as String);
    }
    PlatformMockDb.log(target, 'user.updated', [
      user['full_name'] as String,
      target['name'] as String,
    ], _now);
  }

  @override
  Future<String> resetPassword(String userId) async {
    await Future<void>.delayed(_delay);
    final (company, user) = _find(userId);
    user['must_change_password'] = true;
    PlatformMockDb.log(company, 'user.password_reset', [
      user['full_name'] as String,
      company['name'] as String,
    ], _now);
    return PlatformMockDb.temporaryPassword();
  }

  @override
  Future<void> setActive(String userId, bool active) async {
    await Future<void>.delayed(_delay);
    final (company, user) = _find(userId);
    if (active && user['status'] != 'active') _checkUserLimit(company);
    user['status'] = active ? 'active' : 'inactive';
    PlatformMockDb.log(
      company,
      active ? 'user.activated' : 'user.deactivated',
      [user['full_name'] as String, company['name'] as String],
      _now,
    );
  }

  @override
  Future<void> revokeSessions(String userId) async {
    await Future<void>.delayed(_delay);
    final (company, user) = _find(userId);
    PlatformMockDb.log(company, 'user.sessions_revoked', [
      user['full_name'] as String,
      company['name'] as String,
    ], _now);
  }

  // ** Ayudas ** //

  Map<String, dynamic> _company(String id) => _companies.firstWhere(
    (c) => c['id'] == id,
    orElse: () => throw PlatformUsersNotFoundException(id),
  );

  (Map<String, dynamic>, Map<String, dynamic>) _find(String userId) {
    for (final c in _companies) {
      for (final u in PlatformMockDb.usersOf(c)) {
        if (u['id'] == userId) return (c, u);
      }
    }
    throw PlatformUsersNotFoundException(userId);
  }

  /// La licencia limita los usuarios activos de la compañía.
  static void _checkUserLimit(Map<String, dynamic> company) {
    final max = (company['max_users'] as num).toInt();
    final active = PlatformMockDb.usersOf(company)
        .where((u) => u['status'] == 'active')
        .length;
    if (active >= max) {
      throw PlatformUsersConflictException('user_limit', maxUsers: max);
    }
  }

  /// Un empleado empieza con todos los locales de su compañía; un
  /// administrador ve todos sin asignación.
  static List<String> _defaultLocations(
    Map<String, dynamic> company,
    String role,
  ) => role != 'employee'
      ? <String>[]
      : [
          for (final l
              in (company['locations'] as List).cast<Map<String, dynamic>>())
            l['id'] as String,
        ];
}
