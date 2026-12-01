import 'package:sinpe_verify_admin_web/features/companies/data/models/company_list_model.dart';

abstract interface class CompaniesDataSource {
  /// Listado filtrado. [status]: `active`, `suspended` o nulo (todas).
  /// [query]: busca en nombre o código (sin distinguir mayúsculas ni tildes).
  Future<CompanyListModel> getCompanies({String? status, String? query});

  Future<void> suspendCompany(String companyId);

  Future<void> reactivateCompany(String companyId);

  /// Devuelve cuántos usuarios tenían sesión abierta.
  Future<int> revokeCompanyAccess(String companyId);
}

/// Compañías de prueba tomadas del prototipo. Guarda los cambios
/// (suspender / reactivar) en memoria mientras la app esté abierta.
///
/// Se reemplazará por un datasource remoto con la misma forma de JSON.
class CompaniesMockDataSource implements CompaniesDataSource {
  const CompaniesMockDataSource({this.now});

  /// Momento de referencia (para pruebas). Por defecto, ahora.
  final DateTime Function()? now;

  static const Duration _delay = Duration(milliseconds: 450);
  static const Duration _costaRicaOffset = Duration(hours: 6);

  /// Estado en memoria, compartido por todas las instancias.
  static List<Map<String, dynamic>>? _rows;

  /// Vuelve a los datos iniciales (para pruebas).
  static void reset() => _rows = null;

  List<Map<String, dynamic>> get _companies =>
      _rows ??= _seed((now ?? DateTime.now)().toUtc());

  @override
  Future<CompanyListModel> getCompanies({String? status, String? query}) async {
    await Future<void>.delayed(_delay);
    final q = _fold(query ?? '');
    final items = _companies.where((c) {
      if (status != null && c['status'] != status) return false;
      if (q.isEmpty) return true;
      return _fold(c['name'] as String).contains(q) ||
          _fold(c['code'] as String).contains(q);
    }).toList();

    return CompanyListModel.fromJson({
      'items': items,
      'total_count': _companies.length,
      'active_count': _companies.where((c) => c['status'] == 'active').length,
    });
  }

  @override
  Future<void> suspendCompany(String companyId) async {
    await Future<void>.delayed(_delay);
    _find(companyId)['status'] = 'suspended';
  }

  @override
  Future<void> reactivateCompany(String companyId) async {
    await Future<void>.delayed(_delay);
    _find(companyId)['status'] = 'active';
  }

  @override
  Future<int> revokeCompanyAccess(String companyId) async {
    await Future<void>.delayed(_delay);
    return _find(companyId)['users_count'] as int;
  }

  Map<String, dynamic> _find(String id) => _companies.firstWhere(
    (c) => c['id'] == id,
    orElse: () => throw StateError('Company $id not found'),
  );

  /// Minúsculas y sin tildes, para buscar "cafe" y encontrar "Café".
  static String _fold(String text) {
    const from = 'áéíóúüñ';
    const to = 'aeiouun';
    final lower = text.trim().toLowerCase();
    final buffer = StringBuffer();
    for (final ch in lower.split('')) {
      final i = from.indexOf(ch);
      buffer.write(i >= 0 ? to[i] : ch);
    }
    return buffer.toString();
  }

  static List<Map<String, dynamic>> _seed(DateTime nowUtc) {
    // Medianoche de hoy en Costa Rica, expresada en UTC.
    final crNow = nowUtc.subtract(_costaRicaOffset);
    final crMidnightUtc = DateTime.utc(
      crNow.year,
      crNow.month,
      crNow.day,
    ).add(_costaRicaOffset);
    String inDays(int days) => crMidnightUtc
        .add(Duration(days: days, hours: 23, minutes: 59))
        .toIso8601String();
    String at(int daysAgo, int hour, int minute) => crMidnightUtc
        .subtract(Duration(days: daysAgo))
        .add(Duration(hours: hour, minutes: minute))
        .toIso8601String();
    String minutesAgo(int minutes) =>
        nowUtc.subtract(Duration(minutes: minutes)).toIso8601String();

    return [
      {
        'id': 'co-01',
        'code': 'SV-0142',
        'name': 'Panadería La Esquina',
        'status': 'active',
        'license_plan': 'pro',
        'license_status': 'active',
        'license_ends_at': inDays(113),
        'users_count': 4,
        'locations_count': 3,
        'bank_status': 'connected',
        'last_activity_at': minutesAgo(3),
      },
      {
        'id': 'co-02',
        'code': 'SV-0157',
        'name': 'Soda El Rinconcito',
        'status': 'active',
        'license_plan': 'basic',
        'license_status': 'active',
        'license_ends_at': inDays(259),
        'users_count': 2,
        'locations_count': 1,
        'bank_status': 'connected',
        'last_activity_at': at(1, 17, 25),
      },
      {
        'id': 'co-03',
        'code': 'SV-0098',
        'name': 'Ferretería Los Pinos',
        'status': 'suspended',
        'license_plan': 'pro',
        'license_status': 'active',
        'license_ends_at': inDays(65),
        'users_count': 1,
        'locations_count': 2,
        'bank_status': 'disconnected',
        'last_activity_at': at(28, 15, 40),
      },
      {
        'id': 'co-04',
        'code': 'SV-0121',
        'name': 'Farmacia San Rafael',
        'status': 'active',
        'license_plan': 'pro',
        'license_status': 'expired',
        'license_ends_at': inDays(-8),
        'users_count': 1,
        'locations_count': 1,
        'bank_status': 'expired',
        'last_activity_at': at(16, 10, 5),
      },
      {
        'id': 'co-05',
        'code': 'SV-0133',
        'name': 'Café Montaña',
        'status': 'active',
        'license_plan': 'enterprise',
        'license_status': 'active',
        'license_ends_at': inDays(12),
        'users_count': 2,
        'locations_count': 1,
        'bank_status': 'sync_error',
        'last_activity_at': minutesAgo(95),
      },
      {
        'id': 'co-06',
        'code': 'SV-0164',
        'name': 'Salón Bella Vista',
        'status': 'active',
        'license_plan': 'basic',
        'license_status': 'active',
        'license_ends_at': inDays(28),
        'users_count': 1,
        'locations_count': 1,
        'bank_status': 'connected',
        'last_activity_at': at(1, 12, 0),
      },
    ];
  }
}
