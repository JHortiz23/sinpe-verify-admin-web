import 'package:sinpe_verify_admin_web/core/entities/license.dart';
import 'package:sinpe_verify_admin_web/features/licenses/domain/entities/license_entity.dart';

/// Fila de `licenses` con el nombre de su compañía.
class LicenseModel {
  final String companyId;
  final String companyName;
  final String plan;
  final String status;
  final DateTime startsAt;
  final DateTime endsAt;
  final int maxUsers;
  final int maxLocations;

  const LicenseModel({
    required this.companyId,
    required this.companyName,
    required this.plan,
    required this.status,
    required this.startsAt,
    required this.endsAt,
    required this.maxUsers,
    required this.maxLocations,
  });

  factory LicenseModel.fromJson(Map<String, dynamic> json) => LicenseModel(
    companyId: json['company_id'] as String,
    companyName: json['company_name'] as String,
    plan: json['plan'] as String,
    status: json['status'] as String,
    startsAt: DateTime.parse(json['starts_at'] as String).toUtc(),
    endsAt: DateTime.parse(json['ends_at'] as String).toUtc(),
    maxUsers: (json['max_users'] as num?)?.toInt() ?? 0,
    maxLocations: (json['max_locations'] as num?)?.toInt() ?? 0,
  );

  /// Nulo si el plan o el estado no se reconocen (la fila se omite).
  LicenseEntity? toEntity() {
    final licensePlan = LicensePlan.fromDb(plan);
    final licenseStatus = LicenseStatus.fromDb(status);
    if (licensePlan == null || licenseStatus == null) return null;
    return LicenseEntity(
      companyId: companyId,
      companyName: companyName,
      plan: licensePlan,
      status: licenseStatus,
      startsAt: startsAt,
      endsAt: endsAt,
      maxUsers: maxUsers,
      maxLocations: maxLocations,
    );
  }
}
