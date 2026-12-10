import 'package:sinpe_verify_admin_web/features/licenses/domain/entities/license_entity.dart';

/// Todos los métodos lanzan [LicensesFailure] si fallan.
abstract interface class LicensesRepository {
  /// Licencias de todas las compañías, la que vence primero arriba.
  Future<List<LicenseEntity>> getLicenses();

  /// Suma 12 meses desde el vencimiento (o desde hoy si ya venció o fue
  /// cancelada) y deja la licencia activa. Devuelve el vencimiento nuevo.
  Future<DateTime> renewLicense(String companyId);
}
