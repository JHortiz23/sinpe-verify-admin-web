import 'package:sinpe_verify_admin_web/features/companies/domain/entities/created_company_entity.dart';

class CreatedCompanyModel {
  final String companyId;
  final String companyCode;
  final String companyName;
  final String adminFullName;
  final String adminUsername;
  final String temporaryPassword;

  const CreatedCompanyModel({
    required this.companyId,
    required this.companyCode,
    required this.companyName,
    required this.adminFullName,
    required this.adminUsername,
    required this.temporaryPassword,
  });

  factory CreatedCompanyModel.fromJson(Map<String, dynamic> json) =>
      CreatedCompanyModel(
        companyId: json['company_id'] as String,
        companyCode: json['company_code'] as String,
        companyName: json['company_name'] as String,
        adminFullName: json['admin_full_name'] as String,
        adminUsername: json['admin_username'] as String,
        temporaryPassword: json['temporary_password'] as String,
      );

  CreatedCompanyEntity toEntity() => CreatedCompanyEntity(
    companyId: companyId,
    companyCode: companyCode,
    companyName: companyName,
    adminFullName: adminFullName,
    adminUsername: adminUsername,
    temporaryPassword: temporaryPassword,
  );
}
