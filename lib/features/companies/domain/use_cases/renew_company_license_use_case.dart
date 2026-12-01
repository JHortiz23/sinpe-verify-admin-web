import 'package:sinpe_verify_admin_web/features/companies/domain/repositories/companies_repository.dart';

/// Renueva la licencia 12 meses. Devuelve el vencimiento nuevo.
class RenewCompanyLicenseUseCase {
  final CompaniesRepository _repository;

  const RenewCompanyLicenseUseCase(this._repository);

  Future<DateTime> call(String companyId) =>
      _repository.renewLicense(companyId);
}
