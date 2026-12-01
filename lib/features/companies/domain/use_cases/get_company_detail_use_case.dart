import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_detail_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/repositories/companies_repository.dart';

class GetCompanyDetailUseCase {
  final CompaniesRepository _repository;

  const GetCompanyDetailUseCase(this._repository);

  Future<CompanyDetailEntity> call(String companyId) =>
      _repository.getCompanyDetail(companyId);
}
