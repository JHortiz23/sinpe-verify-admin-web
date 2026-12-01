import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/repositories/companies_repository.dart';

/// Suspende una compañía activa o reactiva una suspendida.
class ChangeCompanyStatusUseCase {
  final CompaniesRepository _repository;

  const ChangeCompanyStatusUseCase(this._repository);

  /// Devuelve el estado nuevo.
  Future<CompanyStatus> call(CompanyEntity company) async {
    if (company.isActive) {
      await _repository.suspendCompany(company.id);
      return CompanyStatus.suspended;
    }
    await _repository.reactivateCompany(company.id);
    return CompanyStatus.active;
  }
}
