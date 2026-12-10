import 'package:sinpe_verify_admin_web/core/mock/platform_mock_db.dart';
import 'package:sinpe_verify_admin_web/features/licenses/data/models/license_model.dart';

/// La compañía no existe (HTTP 404).
class LicensesNotFoundException implements Exception {
  const LicensesNotFoundException(this.companyId);

  final String companyId;

  @override
  String toString() => 'LicensesNotFoundException($companyId)';
}

abstract interface class LicensesDataSource {
  /// Licencias ordenadas por `ends_at` (la que vence primero arriba).
  Future<List<LicenseModel>> getLicenses();

  /// Devuelve el vencimiento nuevo (ISO 8601, UTC).
  Future<String> renewLicense(String companyId);
}

/// Licencias leídas de [PlatformMockDb] (las mismas que muestra el detalle
/// de compañía). Renovar queda en la auditoría de la compañía.
///
/// Se reemplazará por un datasource remoto con la misma forma de JSON.
class LicensesMockDataSource implements LicensesDataSource {
  const LicensesMockDataSource({this.now});

  /// Momento de referencia (para pruebas). Por defecto, ahora.
  final DateTime Function()? now;

  static const Duration _delay = Duration(milliseconds: 450);

  DateTime get _now => (now ?? DateTime.now)().toUtc();

  List<Map<String, dynamic>> get _companies => PlatformMockDb.companies(_now);

  @override
  Future<List<LicenseModel>> getLicenses() async {
    await Future<void>.delayed(_delay);
    final rows =
        [
          for (final c in _companies)
            {
              'company_id': c['id'],
              'company_name': c['name'],
              'plan': c['license_plan'],
              'status': c['license_status'],
              'starts_at': c['license_starts_at'],
              'ends_at': c['license_ends_at'],
              'max_users': c['max_users'],
              'max_locations': c['max_locations'],
            },
        ]..sort(
          (a, b) => (a['ends_at'] as String).compareTo(b['ends_at'] as String),
        );
    return rows.map(LicenseModel.fromJson).toList();
  }

  @override
  Future<String> renewLicense(String companyId) async {
    await Future<void>.delayed(_delay);
    final c = _companies.firstWhere(
      (c) => c['id'] == companyId,
      orElse: () => throw LicensesNotFoundException(companyId),
    );
    // Misma regla que `LicenseEntity.renewedEndsAt` (la aplica el servidor).
    final current = DateTime.parse(c['license_ends_at'] as String);
    final active = c['license_status'] == 'active' && current.isAfter(_now);
    final from = active ? current : _now;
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
    PlatformMockDb.log(c, 'license.renewed', [
      c['name'] as String,
      '12 meses',
    ], _now);
    return newEnd.toIso8601String();
  }
}
