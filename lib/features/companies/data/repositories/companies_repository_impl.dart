import 'package:sinpe_verify_admin_web/features/companies/data/datasources/companies_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/companies/data/models/new_company_model.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_detail_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_list_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/created_company_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/new_company_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/errors/companies_failure.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/repositories/companies_repository.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/value_objects/company_search_query.dart';

class CompaniesRepositoryImpl implements CompaniesRepository {
  final CompaniesDataSource _dataSource;

  const CompaniesRepositoryImpl(this._dataSource);

  // ** Listado ** //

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

  // ** Alta ** //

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

  // ** Detalle ** //

  @override
  Future<CompanyDetailEntity> getCompanyDetail(String companyId) async {
    final CompanyDetailEntity? detail;
    try {
      detail = (await _dataSource.getCompanyDetail(companyId)).toEntity();
    } on CompaniesNotFoundException {
      throw const CompanyNotFoundFailure();
    } catch (_) {
      throw const CompaniesLoadFailure();
    }
    if (detail == null) throw const CompaniesLoadFailure();
    return detail;
  }

  @override
  Future<void> updateLicense(String companyId, CompanyLicenseUpdate update) =>
      _action(
        () => _dataSource.updateLicense(companyId, {
          'plan': update.plan.dbValue,
          'ends_at': update.endsAt.toUtc().toIso8601String(),
          'max_users': update.maxUsers,
          'max_locations': update.maxLocations,
        }),
      );

  @override
  Future<DateTime> renewLicense(String companyId) => _action(
    () async =>
        DateTime.parse(await _dataSource.renewLicense(companyId)).toUtc(),
  );

  @override
  Future<void> cancelLicense(String companyId) =>
      _action(() => _dataSource.cancelLicense(companyId));

  @override
  Future<String> resetUserPassword(String companyId, String userId) =>
      _action(() => _dataSource.resetUserPassword(companyId, userId));

  @override
  Future<void> setUserActive(
    String companyId,
    String userId, {
    required bool active,
  }) => _action(() => _dataSource.setUserActive(companyId, userId, active));

  @override
  Future<void> requestBankReconnect(String companyId) =>
      _action(() => _dataSource.requestBankReconnect(companyId));

  Future<T> _action<T>(Future<T> Function() run) async {
    try {
      return await run();
    } on CompaniesNotFoundException {
      throw const CompanyNotFoundFailure();
    } catch (_) {
      throw const CompaniesActionFailure();
    }
  }
}
