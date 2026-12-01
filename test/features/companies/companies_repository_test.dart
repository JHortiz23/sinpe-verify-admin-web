import 'package:flutter_test/flutter_test.dart';
import 'package:sinpe_verify_admin_web/core/entities/bank_connection_status.dart';
import 'package:sinpe_verify_admin_web/core/entities/license.dart';
import 'package:sinpe_verify_admin_web/features/companies/data/datasources/companies_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/companies/data/repositories/companies_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/errors/companies_failure.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/use_cases/change_company_status_use_case.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/value_objects/company_search_query.dart';

void main() {
  final now = DateTime.utc(2026, 11, 30, 16, 50); // 10:50 en Costa Rica
  final repository = CompaniesRepositoryImpl(
    CompaniesMockDataSource(now: () => now),
  );

  setUp(CompaniesMockDataSource.reset);

  test('lista todas con los totales de la plataforma', () async {
    final list = await repository.getCompanies();
    expect(list.items, hasLength(6));
    expect(list.totalCount, 6);
    expect(list.activeCount, 5);

    final cafe = list.items.firstWhere((c) => c.code == 'SV-0133');
    expect(cafe.name, 'Café Montaña');
    expect(cafe.licensePlan, LicensePlan.enterprise);
    expect(cafe.bankStatus, BankConnectionStatus.syncError);
    expect(cafe.licenseDaysRemaining(now), 12);
    expect(cafe.isLicenseExpiringSoon(now), isTrue);
  });

  test('una licencia vencida no cuenta como "por vencer"', () async {
    final list = await repository.getCompanies();
    final farmacia = list.items.firstWhere((c) => c.code == 'SV-0121');
    expect(farmacia.licenseStatus, LicenseStatus.expired);
    expect(farmacia.isLicenseExpiringSoon(now), isFalse);
  });

  test('filtra por estado sin cambiar los totales', () async {
    final suspended = await repository.getCompanies(
      status: CompanyStatus.suspended,
    );
    expect(suspended.items.map((c) => c.name), ['Ferretería Los Pinos']);
    expect(suspended.totalCount, 6);
  });

  test('busca por nombre sin tildes ni mayúsculas, y por ID', () async {
    final byName = await repository.getCompanies(
      query: CompanySearchQuery('CAFE'),
    );
    expect(byName.items.single.name, 'Café Montaña');

    final byCode = await repository.getCompanies(
      query: CompanySearchQuery('sv-0164'),
    );
    expect(byCode.items.single.name, 'Salón Bella Vista');

    final none = await repository.getCompanies(
      query: CompanySearchQuery('zzz'),
    );
    expect(none.items, isEmpty);
  });

  test('suspender y reactivar cambia el estado y los totales', () async {
    final useCase = ChangeCompanyStatusUseCase(repository);
    var company = (await repository.getCompanies(
      query: CompanySearchQuery('SV-0142'),
    )).items.single;

    expect(await useCase(company), CompanyStatus.suspended);
    var list = await repository.getCompanies();
    expect(list.activeCount, 4);
    company = list.items.firstWhere((c) => c.id == company.id);
    expect(company.status, CompanyStatus.suspended);

    expect(await useCase(company), CompanyStatus.active);
    list = await repository.getCompanies();
    expect(list.activeCount, 5);
  });

  test('revocar accesos cuenta solo usuarios activos', () async {
    // Panadería tiene 4 usuarios; Kevin está inactivo.
    expect(await repository.revokeCompanyAccess('co-01'), 3);
  });

  test('una compañía inexistente da CompanyNotFoundFailure', () {
    expect(
      repository.suspendCompany('nope'),
      throwsA(isA<CompanyNotFoundFailure>()),
    );
  });

  test('la búsqueda se normaliza', () {
    expect(CompanySearchQuery('  café   montaña ').value, 'café montaña');
    expect(CompanySearchQuery(null).isEmpty, isTrue);
    expect(
      CompanySearchQuery('x' * 200).value.length,
      CompanySearchQuery.maxLength,
    );
  });
}
