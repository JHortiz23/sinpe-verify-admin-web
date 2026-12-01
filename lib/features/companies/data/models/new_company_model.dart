import 'package:sinpe_verify_admin_web/features/companies/domain/entities/new_company_entity.dart';

/// Cuerpo de la petición para crear una compañía (nombres de columnas del
/// SPEC: `companies`, `licenses`, `users`).
abstract final class NewCompanyModel {
  static Map<String, dynamic> toJson(NewCompanyEntity company) {
    final b = company.business;
    final l = company.license;
    final a = company.admin;
    final address = b.address?.trim() ?? '';
    return {
      'company': {
        'name': b.tradeName.trim(),
        'legal_name': b.legalName.trim(),
        'legal_id': b.legalId.value,
        'phone': b.phone?.value,
        'email': b.email?.value,
        'address': address.isEmpty ? null : address,
      },
      'license': {
        'plan': l.plan.dbValue,
        'starts_at': l.startsAt.toUtc().toIso8601String(),
        'ends_at': l.endsAt.toUtc().toIso8601String(),
        'max_users': l.maxUsers,
        'max_locations': l.maxLocations,
      },
      'admin': {
        'full_name': a.fullName.trim(),
        'email': a.email.value,
        'username': a.username.value,
      },
    };
  }
}
