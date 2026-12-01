import 'package:sinpe_verify_admin_web/core/entities/bank_connection_status.dart';
import 'package:sinpe_verify_admin_web/core/entities/license.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_entity.dart';

class CompanyModel {
  final String id;
  final String code;
  final String name;
  final String status;
  final String licensePlan;
  final String licenseStatus;
  final DateTime licenseEndsAt;
  final int usersCount;
  final int locationsCount;
  final String bankStatus;
  final DateTime? lastActivityAt;

  const CompanyModel({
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

  factory CompanyModel.fromJson(Map<String, dynamic> json) => CompanyModel(
    id: json['id'] as String,
    code: json['code'] as String,
    name: json['name'] as String,
    status: json['status'] as String,
    licensePlan: json['license_plan'] as String,
    licenseStatus: json['license_status'] as String,
    licenseEndsAt: DateTime.parse(json['license_ends_at'] as String).toUtc(),
    usersCount: (json['users_count'] as num?)?.toInt() ?? 0,
    locationsCount: (json['locations_count'] as num?)?.toInt() ?? 0,
    bankStatus: json['bank_status'] as String? ?? 'not_connected',
    lastActivityAt: json['last_activity_at'] == null
        ? null
        : DateTime.parse(json['last_activity_at'] as String).toUtc(),
  );

  /// Nulo si algún valor no se reconoce (la fila se omite).
  CompanyEntity? toEntity() {
    final companyStatus = CompanyStatus.fromDb(status);
    final plan = LicensePlan.fromDb(licensePlan);
    final license = LicenseStatus.fromDb(licenseStatus);
    final bank = BankConnectionStatus.fromDb(bankStatus);
    if (companyStatus == null ||
        plan == null ||
        license == null ||
        bank == null) {
      return null;
    }
    return CompanyEntity(
      id: id,
      code: code,
      name: name,
      status: companyStatus,
      licensePlan: plan,
      licenseStatus: license,
      licenseEndsAt: licenseEndsAt,
      usersCount: usersCount,
      locationsCount: locationsCount,
      bankStatus: bank,
      lastActivityAt: lastActivityAt,
    );
  }
}
