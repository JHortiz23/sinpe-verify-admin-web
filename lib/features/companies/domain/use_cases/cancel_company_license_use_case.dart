import 'package:sinpe_verify_admin_web/features/companies/domain/repositories/companies_repository.dart';

/// Cancela la licencia: los usuarios pierden acceso hasta una licencia nueva.
class CancelCompanyLicenseUseCase {
  final CompaniesRepository _repository;

  const CancelCompanyLicenseUseCase(this._repository);

  Future<void> call(String companyId) => _repository.cancelLicense(companyId);
}
