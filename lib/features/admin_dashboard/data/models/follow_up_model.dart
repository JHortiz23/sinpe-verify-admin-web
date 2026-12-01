import 'package:sinpe_verify_admin_web/core/entities/bank_connection_status.dart';
import 'package:sinpe_verify_admin_web/core/entities/license.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/entities/follow_up_entity.dart';

class FollowUpModel {
  /// `license_expiring`, `license_inactive` o `bank_connection`.
  final String type;
  final String companyId;
  final String companyName;
  final String? licensePlan;
  final String? licenseStatus;
  final DateTime? licenseEndsAt;
  final int? daysRemaining;
  final String? bankStatus;

  const FollowUpModel({
    required this.type,
    required this.companyId,
    required this.companyName,
    this.licensePlan,
    this.licenseStatus,
    this.licenseEndsAt,
    this.daysRemaining,
    this.bankStatus,
  });

  factory FollowUpModel.fromJson(Map<String, dynamic> json) => FollowUpModel(
    type: json['type'] as String,
    companyId: json['company_id'] as String,
    companyName: json['company_name'] as String,
    licensePlan: json['license_plan'] as String?,
    licenseStatus: json['license_status'] as String?,
    licenseEndsAt: json['license_ends_at'] == null
        ? null
        : DateTime.parse(json['license_ends_at'] as String).toUtc(),
    daysRemaining: (json['days_remaining'] as num?)?.toInt(),
    bankStatus: json['bank_status'] as String?,
  );

  /// Nulo si el tipo o sus datos no se reconocen (se omite en vez de mostrar
  /// un seguimiento incompleto).
  FollowUpEntity? toEntity() {
    switch (type) {
      case 'license_expiring':
        final plan = LicensePlan.fromDb(licensePlan);
        if (plan == null || licenseEndsAt == null || daysRemaining == null) {
          return null;
        }
        return LicenseExpiringFollowUp(
          companyId: companyId,
          companyName: companyName,
          plan: plan,
          endsAt: licenseEndsAt!,
          daysRemaining: daysRemaining!,
        );
      case 'license_inactive':
        final status = LicenseStatus.fromDb(licenseStatus);
        if (status == null || !status.blocksAccess) return null;
        return LicenseInactiveFollowUp(
          companyId: companyId,
          companyName: companyName,
          status: status,
        );
      case 'bank_connection':
        final issue = BankConnectionStatus.fromDb(bankStatus);
        if (issue == null || !issue.isDown) return null;
        return BankConnectionFollowUp(
          companyId: companyId,
          companyName: companyName,
          issue: issue,
        );
      default:
        return null;
    }
  }
}
