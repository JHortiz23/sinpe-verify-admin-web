import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/core/entities/bank_connection_status.dart';
import 'package:sinpe_verify_admin_web/core/entities/license.dart';
import 'package:sinpe_verify_admin_web/core/entities/platform_activity_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_entity.dart';

/// Detalle de una compañía para el Super Admin: datos del listado más
/// métricas agregadas, usuarios, locales, licencia y actividad.
/// Nunca incluye datos personales de los clientes del comercio (SPEC R6).
class CompanyDetailEntity {
  final CompanyEntity company;
  final DateTime createdAt;
  final DateTime licenseStartsAt;
  final int maxUsers;
  final int maxLocations;

  /// Conteos agregados (sin datos personales).
  final int transactionsTotal;
  final int customersTotal;

  final List<CompanyUserEntity> users;
  final List<CompanyLocationEntity> locations;

  /// Auditoría de plataforma de esta compañía, la más reciente primero.
  final List<PlatformActivityEntity> activity;

  const CompanyDetailEntity({
    required this.company,
    required this.createdAt,
    required this.licenseStartsAt,
    required this.maxUsers,
    required this.maxLocations,
    required this.transactionsTotal,
    required this.customersTotal,
    required this.users,
    required this.locations,
    required this.activity,
  });

  int get activeUsersCount => users.where((u) => u.isActive).length;

  /// Algún local con el correo bancario caído (se puede avisar al comercio).
  bool get hasBankIssues =>
      locations.any((l) => l.bankStatus != BankConnectionStatus.connected);
}

/// Usuario del comercio (Administrador o Empleado). Sin datos de clientes.
class CompanyUserEntity {
  final String id;
  final String fullName;
  final String username;
  final UserRole role;
  final bool isActive;

  /// Tiene contraseña temporal sin cambiar (recién creado o restablecido).
  final bool mustChangePassword;
  final DateTime? lastAccessAt;

  const CompanyUserEntity({
    required this.id,
    required this.fullName,
    required this.username,
    required this.role,
    required this.isActive,
    required this.mustChangePassword,
    required this.lastAccessAt,
  });

  String get initials {
    final parts = fullName
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty);
    return parts.take(2).map((p) => p[0].toUpperCase()).join();
  }

  String get firstName => fullName.trim().split(RegExp(r'\s+')).first;
}

/// Local de la compañía con su correo bancario.
class CompanyLocationEntity {
  final String id;
  final String name;

  /// Número SINPE del local (8 dígitos), si ya se configuró.
  final String? sinpeNumber;
  final String? bankEmail;
  final String? bankName;
  final BankConnectionStatus bankStatus;
  final DateTime? lastSyncAt;

  const CompanyLocationEntity({
    required this.id,
    required this.name,
    required this.sinpeNumber,
    required this.bankEmail,
    required this.bankName,
    required this.bankStatus,
    required this.lastSyncAt,
  });
}

/// Cambios a la licencia desde el detalle (el inicio no se cambia).
class CompanyLicenseUpdate {
  final LicensePlan plan;
  final DateTime endsAt;
  final int maxUsers;
  final int maxLocations;

  const CompanyLicenseUpdate({
    required this.plan,
    required this.endsAt,
    required this.maxUsers,
    required this.maxLocations,
  });
}

/// Por qué no se pueden guardar los cambios de la licencia.
enum CompanyLicenseUpdateError {
  endBeforeStart,
  usersBelowActive,
  locationsBelowCurrent,
}

extension CompanyLicenseRules on CompanyDetailEntity {
  /// Reglas: vence después de empezar; los límites no pueden quedar por
  /// debajo de lo que la compañía ya usa. Nulo si todo está bien.
  CompanyLicenseUpdateError? validateLicenseUpdate(
    CompanyLicenseUpdate update,
  ) {
    DateTime day(DateTime d) => DateTime.utc(d.year, d.month, d.day);
    if (!day(update.endsAt).isAfter(day(licenseStartsAt))) {
      return CompanyLicenseUpdateError.endBeforeStart;
    }
    if (update.maxUsers < activeUsersCount) {
      return CompanyLicenseUpdateError.usersBelowActive;
    }
    if (update.maxLocations < locations.length) {
      return CompanyLicenseUpdateError.locationsBelowCurrent;
    }
    return null;
  }
}
