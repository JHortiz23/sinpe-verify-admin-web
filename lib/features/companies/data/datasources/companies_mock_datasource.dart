import 'dart:math';

import 'package:sinpe_verify_admin_web/features/companies/data/datasources/companies_mock_seed.dart';
import 'package:sinpe_verify_admin_web/features/companies/data/models/company_detail_model.dart';
import 'package:sinpe_verify_admin_web/features/companies/data/models/company_list_model.dart';
import 'package:sinpe_verify_admin_web/features/companies/data/models/created_company_model.dart';

/// El servidor rechazó el alta porque un dato ya existe (HTTP 409).
/// [field]: `name`, `legal_id` o `username`.
class CompaniesConflictException implements Exception {
  const CompaniesConflictException(this.field);

  final String field;

  @override
  String toString() => 'CompaniesConflictException($field)';
}

/// La compañía o el usuario no existen (HTTP 404).
class CompaniesNotFoundException implements Exception {
  const CompaniesNotFoundException(this.id);

  final String id;

  @override
  String toString() => 'CompaniesNotFoundException($id)';
}

abstract interface class CompaniesDataSource {
  /// Listado filtrado. [status]: `active`, `suspended` o nulo (todas).
  /// [query]: busca en nombre o código (sin distinguir mayúsculas ni tildes).
  Future<CompanyListModel> getCompanies({String? status, String? query});

  Future<void> suspendCompany(String companyId);

  Future<void> reactivateCompany(String companyId);

  /// Devuelve cuántos usuarios tenían sesión abierta.
  Future<int> revokeCompanyAccess(String companyId);

  /// Crea compañía + licencia + "Local principal" + administrador inicial.
  /// [body]: ver `NewCompanyModel.toJson`. Lanza
  /// [CompaniesConflictException] si el nombre, la cédula o el usuario ya existen.
  Future<CreatedCompanyModel> createCompany(Map<String, dynamic> body);

  // ** Detalle ** //

  Future<CompanyDetailModel> getCompanyDetail(String companyId);

  /// [body]: `plan`, `ends_at`, `max_users`, `max_locations`.
  Future<void> updateLicense(String companyId, Map<String, dynamic> body);

  /// Devuelve el vencimiento nuevo (ISO 8601, UTC).
  Future<String> renewLicense(String companyId);

  Future<void> cancelLicense(String companyId);

  /// Devuelve la contraseña temporal.
  Future<String> resetUserPassword(String companyId, String userId);

  Future<void> setUserActive(String companyId, String userId, bool active);

  Future<void> requestBankReconnect(String companyId);
}

/// Compañías de prueba ([companiesMockSeed]). Guarda los cambios en memoria
/// mientras la app esté abierta y registra cada acción en la auditoría,
/// como lo hará el servidor (SPEC R12).
///
/// Se reemplazará por un datasource remoto con la misma forma de JSON.
class CompaniesMockDataSource implements CompaniesDataSource {
  const CompaniesMockDataSource({this.now});

  /// Momento de referencia (para pruebas). Por defecto, ahora.
  final DateTime Function()? now;

  static const Duration _delay = Duration(milliseconds: 450);

  /// Quién hace las acciones en el mock (el Super Admin de prueba). El
  /// servidor lo tomará de la sesión.
  static const String _actorName = 'Marcela Vega';

  /// Usuarios de prueba del login (no pertenecen a una compañía del mock).
  static const Set<String> _loginUsernames = {
    'superadmin',
    'admin',
    'empleado',
  };

  /// Estado en memoria, compartido por todas las instancias.
  static List<Map<String, dynamic>>? _rows;
  static int _nextId = 1000;

  /// Vuelve a los datos iniciales (para pruebas).
  static void reset() => _rows = null;

  DateTime get _now => (now ?? DateTime.now)().toUtc();

  List<Map<String, dynamic>> get _companies =>
      _rows ??= companiesMockSeed(_now);

  // ** Listado ** //

  @override
  Future<CompanyListModel> getCompanies({String? status, String? query}) async {
    await Future<void>.delayed(_delay);
    final q = _fold(query ?? '');
    final items = _companies
        .where((c) {
          if (status != null && c['status'] != status) return false;
          if (q.isEmpty) return true;
          return _fold(c['name'] as String).contains(q) ||
              _fold(c['code'] as String).contains(q);
        })
        .map(_summary)
        .toList();

    return CompanyListModel.fromJson({
      'items': items,
      'total_count': _companies.length,
      'active_count': _companies.where((c) => c['status'] == 'active').length,
    });
  }

  /// Campos del listado. Usuarios, locales y estado bancario se calculan
  /// como lo hará la base (peor estado entre los locales configurados).
  static Map<String, dynamic> _summary(Map<String, dynamic> c) {
    final locations = (c['locations'] as List).cast<Map<String, dynamic>>();
    const severity = ['connected', 'sync_error', 'expired', 'disconnected'];
    final configured = locations
        .map((l) => l['bank_status'] as String)
        .where((s) => s != 'not_connected')
        .toList();
    final bankStatus = configured.isEmpty
        ? 'not_connected'
        : configured.reduce(
            (a, b) => severity.indexOf(a) >= severity.indexOf(b) ? a : b,
          );

    return {
      ...c,
      'users_count': (c['users'] as List).length,
      'locations_count': locations.length,
      'bank_status': bankStatus,
    };
  }

  @override
  Future<void> suspendCompany(String companyId) async {
    await Future<void>.delayed(_delay);
    final c = _find(companyId);
    c['status'] = 'suspended';
    _log(c, 'company.suspended', [c['name'] as String]);
  }

  @override
  Future<void> reactivateCompany(String companyId) async {
    await Future<void>.delayed(_delay);
    final c = _find(companyId);
    c['status'] = 'active';
    _log(c, 'company.reactivated', [c['name'] as String]);
  }

  @override
  Future<int> revokeCompanyAccess(String companyId) async {
    await Future<void>.delayed(_delay);
    final c = _find(companyId);
    final active = _users(c).where((u) => u['status'] == 'active').length;
    _log(c, 'company.access_revoked', [c['name'] as String]);
    return active;
  }

  // ** Alta ** //

  @override
  Future<CreatedCompanyModel> createCompany(Map<String, dynamic> body) async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
    final company = body['company'] as Map<String, dynamic>;
    final license = body['license'] as Map<String, dynamic>;
    final admin = body['admin'] as Map<String, dynamic>;
    final name = company['name'] as String;
    final username = admin['username'] as String;

    if (_companies.any((c) => _fold(c['name'] as String) == _fold(name))) {
      throw const CompaniesConflictException('name');
    }
    if (_companies.any((c) => c['legal_id'] == company['legal_id'])) {
      throw const CompaniesConflictException('legal_id');
    }
    final takenUsernames = {
      ..._loginUsernames,
      for (final c in _companies) ..._users(c).map((u) => u['username']),
    };
    if (takenUsernames.contains(username)) {
      throw const CompaniesConflictException('username');
    }

    final id = 'co-${_nextId++}';
    final code = 'SV-0${170 + _companies.length}';
    final nowIso = _now.toIso8601String();
    final password = _temporaryPassword();
    final row = <String, dynamic>{
      'id': id,
      'code': code,
      'name': name,
      'legal_id': company['legal_id'],
      'status': 'active',
      'created_at': nowIso,
      'license_plan': license['plan'],
      'license_status': 'active',
      'license_starts_at': license['starts_at'],
      'license_ends_at': license['ends_at'],
      'max_users': license['max_users'],
      'max_locations': license['max_locations'],
      'transactions_total': 0,
      'customers_total': 0,
      'last_activity_at': null,
      'users': [
        {
          'id': 'u-${_nextId++}',
          'full_name': admin['full_name'],
          'username': username,
          'role': 'admin',
          'status': 'active',
          'must_change_password': true,
          'last_access_at': null,
        },
      ],
      // "Local principal", todavía sin correo bancario conectado.
      'locations': [
        {
          'id': 'l-${_nextId++}',
          'name': 'Local principal',
          'sinpe_number': null,
          'bank_email': null,
          'bank_name': null,
          'bank_status': 'not_connected',
          'last_sync_at': null,
        },
      ],
      'activity': <Map<String, dynamic>>[],
    };
    _companies.add(row);
    _log(row, 'company.created', [name]);
    _log(row, 'user.created', [admin['full_name'] as String, name]);

    return CreatedCompanyModel.fromJson({
      'company_id': id,
      'company_code': code,
      'company_name': name,
      'admin_full_name': admin['full_name'],
      'admin_username': username,
      'temporary_password': password,
    });
  }

  // ** Detalle ** //

  @override
  Future<CompanyDetailModel> getCompanyDetail(String companyId) async {
    await Future<void>.delayed(_delay);
    return CompanyDetailModel.fromJson(_summary(_find(companyId)));
  }

  @override
  Future<void> updateLicense(
    String companyId,
    Map<String, dynamic> body,
  ) async {
    await Future<void>.delayed(_delay);
    final c = _find(companyId);
    final endsAt = DateTime.parse(body['ends_at'] as String);
    c
      ..['license_plan'] = body['plan']
      ..['license_ends_at'] = body['ends_at']
      ..['max_users'] = body['max_users']
      ..['max_locations'] = body['max_locations'];
    // La base recalcula el estado: una licencia vencida con fecha futura
    // vuelve a estar activa, y una activa con fecha pasada queda vencida.
    final status = c['license_status'];
    if (status == 'expired' && endsAt.isAfter(_now)) {
      c['license_status'] = 'active';
    } else if (status == 'active' && !endsAt.isAfter(_now)) {
      c['license_status'] = 'expired';
    }
    _log(c, 'license.updated', [
      c['name'] as String,
      _planLabel(body['plan'] as String),
    ]);
  }

  @override
  Future<String> renewLicense(String companyId) async {
    await Future<void>.delayed(_delay);
    final c = _find(companyId);
    final current = DateTime.parse(c['license_ends_at'] as String);
    final from = current.isAfter(_now) ? current : _now;
    final newEnd = DateTime.utc(
      from.year + 1,
      from.month,
      from.day,
      from.hour,
      from.minute,
    );
    c
      ..['license_ends_at'] = newEnd.toIso8601String()
      ..['license_status'] = 'active';
    _log(c, 'license.renewed', [c['name'] as String, '12 meses']);
    return newEnd.toIso8601String();
  }

  @override
  Future<void> cancelLicense(String companyId) async {
    await Future<void>.delayed(_delay);
    final c = _find(companyId);
    c['license_status'] = 'cancelled';
    _log(c, 'license.cancelled', [c['name'] as String]);
  }

  @override
  Future<String> resetUserPassword(String companyId, String userId) async {
    await Future<void>.delayed(_delay);
    final c = _find(companyId);
    final u = _findUser(c, userId);
    u['must_change_password'] = true;
    _log(c, 'user.password_reset', [
      u['full_name'] as String,
      c['name'] as String,
    ]);
    return _temporaryPassword();
  }

  @override
  Future<void> setUserActive(
    String companyId,
    String userId,
    bool active,
  ) async {
    await Future<void>.delayed(_delay);
    final c = _find(companyId);
    final u = _findUser(c, userId);
    u['status'] = active ? 'active' : 'inactive';
    _log(c, active ? 'user.activated' : 'user.deactivated', [
      u['full_name'] as String,
      c['name'] as String,
    ]);
  }

  @override
  Future<void> requestBankReconnect(String companyId) async {
    await Future<void>.delayed(_delay);
    final c = _find(companyId);
    _log(c, 'bank.reconnect_requested', [c['name'] as String]);
  }

  // ** Ayudas ** //

  Map<String, dynamic> _find(String id) => _companies.firstWhere(
    (c) => c['id'] == id,
    orElse: () => throw CompaniesNotFoundException(id),
  );

  static List<Map<String, dynamic>> _users(Map<String, dynamic> c) =>
      (c['users'] as List).cast<Map<String, dynamic>>();

  static Map<String, dynamic> _findUser(
    Map<String, dynamic> c,
    String userId,
  ) => _users(c).firstWhere(
    (u) => u['id'] == userId,
    orElse: () => throw CompaniesNotFoundException(userId),
  );

  /// Registra una acción en la auditoría de la compañía.
  void _log(Map<String, dynamic> c, String action, List<String> detail) {
    (c['activity'] as List).add({
      'id': 'a-${_nextId++}',
      'action': action,
      'actor_name': _actorName,
      'detail': detail,
      'created_at': _now.toIso8601String(),
    });
  }

  /// El detalle de auditoría lo escribe el servidor ya en texto.
  static String _planLabel(String plan) => switch (plan) {
    'basic' => 'Básica',
    'pro' => 'Pro',
    'enterprise' => 'Empresa',
    _ => plan,
  };

  /// Contraseña temporal como la del prototipo (`Sv4821!k`). La genera el
  /// servidor; se debe cambiar en el primer ingreso.
  static String _temporaryPassword() {
    final random = Random.secure();
    const letters = 'abcdefghjkmnpqrstuvwxyz';
    final digits = 1000 + random.nextInt(9000);
    return 'Sv$digits!${letters[random.nextInt(letters.length)]}';
  }

  /// Minúsculas y sin tildes, para buscar "cafe" y encontrar "Café".
  static String _fold(String text) {
    const from = 'áéíóúüñ';
    const to = 'aeiouun';
    final buffer = StringBuffer();
    for (final ch in text.trim().toLowerCase().split('')) {
      final i = from.indexOf(ch);
      buffer.write(i >= 0 ? to[i] : ch);
    }
    return buffer.toString();
  }
}
