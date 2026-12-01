import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_list_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/repositories/companies_repository.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/value_objects/company_search_query.dart';

class GetCompaniesUseCase {
  final CompaniesRepository _repository;

  const GetCompaniesUseCase(this._repository);

  Future<CompanyListEntity> call({
    CompanyStatus? status,
    CompanySearchQuery query = CompanySearchQuery.empty,
  }) => _repository.getCompanies(status: status, query: query);
}
