import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_detail_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/repositories/companies_repository.dart';

/// Cambia tipo, vencimiento y límites de la licencia.
class UpdateCompanyLicenseUseCase {
  final CompaniesRepository _repository;

  const UpdateCompanyLicenseUseCase(this._repository);

  Future<void> call(String companyId, CompanyLicenseUpdate update) =>
      _repository.updateLicense(companyId, update);
}
