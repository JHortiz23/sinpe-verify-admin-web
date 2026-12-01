import 'package:sinpe_verify_admin_web/features/companies/data/datasources/companies_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/companies/data/models/new_company_model.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/created_company_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/new_company_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_list_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/errors/companies_failure.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/repositories/companies_repository.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/value_objects/company_search_query.dart';

class CompaniesRepositoryImpl implements CompaniesRepository {
  final CompaniesDataSource _dataSource;

  const CompaniesRepositoryImpl(this._dataSource);

  @override
  Future<CompanyListEntity> getCompanies({
    CompanyStatus? status,
    CompanySearchQuery query = CompanySearchQuery.empty,
  }) async {
    try {
      final result = await _dataSource.getCompanies(
        status: status?.dbValue,
        query: query.isEmpty ? null : query.value,
      );
      return result.toEntity();
    } catch (_) {
      throw const CompaniesLoadFailure();
    }
  }

  @override
  Future<void> suspendCompany(String companyId) =>
      _action(() => _dataSource.suspendCompany(companyId));

  @override
  Future<void> reactivateCompany(String companyId) =>
      _action(() => _dataSource.reactivateCompany(companyId));

  @override
  Future<int> revokeCompanyAccess(String companyId) =>
      _action(() => _dataSource.revokeCompanyAccess(companyId));

  @override
  Future<CreatedCompanyEntity> createCompany(NewCompanyEntity company) async {
    try {
      final created = await _dataSource.createCompany(
        NewCompanyModel.toJson(company),
      );
      return created.toEntity();
    } on CompaniesConflictException catch (e) {
      throw switch (e.field) {
        'name' => const CompanyNameTakenFailure(),
        'legal_id' => const CompanyLegalIdTakenFailure(),
        'username' => const UsernameTakenFailure(),
        _ => const CompanyCreateFailure(),
      };
    } catch (_) {
      throw const CompanyCreateFailure();
    }
  }

  Future<T> _action<T>(Future<T> Function() run) async {
    try {
      return await run();
    } on StateError {
      throw const CompanyNotFoundFailure();
    } catch (_) {
      throw const CompaniesActionFailure();
    }
  }
}
