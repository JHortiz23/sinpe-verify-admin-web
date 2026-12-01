import 'package:sinpe_verify_admin_web/core/entities/bank_connection_status.dart';
import 'package:sinpe_verify_admin_web/core/entities/license.dart';
import 'package:sinpe_verify_admin_web/core/utils/formatters.dart';

/// Estado de una compañía (`companies.status`). Suspendida bloquea el
/// ingreso de todos sus usuarios.
enum CompanyStatus {
  active,
  suspended;

  static CompanyStatus? fromDb(String? value) => switch (value) {
    'active' => CompanyStatus.active,
    'suspended' => CompanyStatus.suspended,
    _ => null,
  };

  String get dbValue => switch (this) {
    CompanyStatus.active => 'active',
    CompanyStatus.suspended => 'suspended',
  };
}

/// Fila del listado de compañías del Super Admin. Solo datos de la compañía
/// y conteos: nunca datos personales de sus clientes (SPEC R6).
class CompanyEntity {
  final String id;

  /// Identificador visible, ej. `SV-0142`.
  final String code;
  final String name;
  final CompanyStatus status;
  final LicensePlan licensePlan;
  final LicenseStatus licenseStatus;

  /// Fin de la licencia, en UTC.
  final DateTime licenseEndsAt;
  final int usersCount;

  /// Locales con correo bancario configurado.
  final int locationsCount;

  /// Peor estado entre los locales configurados.
  final BankConnectionStatus bankStatus;

  /// Última vez que alguien de la compañía usó la app. Nulo si nunca.
  final DateTime? lastActivityAt;

  const CompanyEntity({
    required this.id,
    required this.code,
    required this.name,
    required this.status,
    required this.licensePlan,
    required this.licenseStatus,
    required this.licenseEndsAt,
    required this.usersCount,
    required this.locationsCount,
    required this.bankStatus,
    required this.lastActivityAt,
  });

  bool get isActive => status == CompanyStatus.active;

  /// Días que faltan para que venza la licencia, contando días calendario
  /// de Costa Rica (negativo si ya venció).
  int licenseDaysRemaining(DateTime now) {
    DateTime day(DateTime d) {
      final cr = AppFormatters.toCostaRica(d);
      return DateTime.utc(cr.year, cr.month, cr.day);
    }

    return day(licenseEndsAt).difference(day(now)).inDays;
  }

  /// Licencia activa que vence en 30 días o menos: se resalta (SPEC: Licencias).
  bool isLicenseExpiringSoon(DateTime now) {
    final days = licenseDaysRemaining(now);
    return licenseStatus == LicenseStatus.active && days >= 0 && days <= 30;
  }

  CompanyEntity copyWith({CompanyStatus? status}) => CompanyEntity(
    id: id,
    code: code,
    name: name,
    status: status ?? this.status,
    licensePlan: licensePlan,
    licenseStatus: licenseStatus,
    licenseEndsAt: licenseEndsAt,
    usersCount: usersCount,
    locationsCount: locationsCount,
    bankStatus: bankStatus,
    lastActivityAt: lastActivityAt,
  );
}
