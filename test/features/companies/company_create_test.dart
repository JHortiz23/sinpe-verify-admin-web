import 'package:flutter_test/flutter_test.dart';
import 'package:sinpe_verify_admin_web/core/entities/bank_connection_status.dart';
import 'package:sinpe_verify_admin_web/core/entities/license.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/email_address.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/legal_id.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/phone_number.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/username.dart';
import 'package:sinpe_verify_admin_web/features/companies/data/datasources/companies_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/companies/data/repositories/companies_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/new_company_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/errors/companies_failure.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/value_objects/company_search_query.dart';

NewCompanyEntity _company({
  String name = 'Pulpería Doña Rosa',
  String legalId = '3-101-555555',
  String username = 'rosa',
}) => NewCompanyEntity(
  business: CompanyBusinessDraft(
    tradeName: name,
    legalName: 'Comercial Rosa S.A.',
    legalId: LegalId(legalId),
    phone: PhoneNumber('2222 0000'),
  ),
  license: CompanyLicenseDraft(
    plan: LicensePlan.pro,
    startsAt: DateTime.utc(2026, 11, 30),
    endsAt: DateTime.utc(2027, 11, 30),
    maxUsers: 8,
    maxLocations: 3,
  ),
  admin: InitialAdminDraft(
    fullName: 'Rosa Quirós',
    email: EmailAddress('Rosa@Comercio.cr'),
    username: Username(username),
  ),
);

void main() {
  group('value objects', () {
    test('cédula jurídica: con o sin guiones', () {
      expect(LegalId('3101123456').value, '3-101-123456');
      expect(LegalId.isValid('3-101-123456'), isTrue);
      expect(LegalId.isValid('3-101-12345'), isFalse);
      expect(() => LegalId('abc'), throwsFormatException);
    });

    test('teléfono: 8 dígitos y se muestra 2222-0000', () {
      expect(PhoneNumber('2222 0000').formatted, '2222-0000');
      expect(PhoneNumber.isValid('2222-000'), isFalse);
    });

    test('correo: formato y minúsculas', () {
      expect(EmailAddress('Rosa@Comercio.CR').value, 'rosa@comercio.cr');
      expect(EmailAddress.isValid('rosa@'), isFalse);
      expect(EmailAddress.isValid('rosa comercio.cr'), isFalse);
    });
  });

  group('reglas del asistente', () {
    final today = DateTime(2026, 11, 30);

    test('el vencimiento debe ser posterior al inicio y futuro', () {
      expect(
        CompanyLicenseDraft.validate(
          startsAt: today,
          endsAt: today,
          maxUsers: 1,
          maxLocations: 1,
          today: today,
        ),
        LicenseDraftError.endBeforeStart,
      );
      expect(
        CompanyLicenseDraft.validate(
          startsAt: DateTime(2025, 1, 1),
          endsAt: DateTime(2026, 6, 1),
          maxUsers: 1,
          maxLocations: 1,
          today: today,
        ),
        LicenseDraftError.endInPast,
      );
      expect(
        CompanyLicenseDraft.validate(
          startsAt: today,
          endsAt: DateTime(2027, 11, 30),
          maxUsers: 0,
          maxLocations: 1,
          today: today,
        ),
        LicenseDraftError.invalidLimits,
      );
      expect(
        CompanyLicenseDraft.validate(
          startsAt: today,
          endsAt: DateTime(2027, 11, 30),
          maxUsers: 8,
          maxLocations: 3,
          today: today,
        ),
        isNull,
      );
    });

    test('el usuario se sugiere con el primer nombre, sin tildes', () {
      expect(InitialAdminDraft.suggestUsername('Rosa Quirós'), 'rosa');
      expect(InitialAdminDraft.suggestUsername('  Ángela  Mora'), 'angela');
      expect(InitialAdminDraft.suggestUsername('Ñoño'), 'nono');
    });

    test('cada plan propone sus límites', () {
      expect(LicensePlan.basic.defaultMaxUsers, 3);
      expect(LicensePlan.enterprise.defaultMaxLocations, 10);
    });
  });

  group('alta en el repositorio', () {
    final repository = CompaniesRepositoryImpl(
      CompaniesMockDataSource(now: () => DateTime.utc(2026, 11, 30, 16)),
    );

    setUp(CompaniesMockDataSource.reset);

    test('crea la compañía y devuelve credenciales temporales', () async {
      final created = await repository.createCompany(_company());
      expect(created.companyName, 'Pulpería Doña Rosa');
      expect(created.adminUsername, 'rosa');
      expect(created.temporaryPassword, matches(RegExp(r'^Sv\d{4}![a-z]$')));
      expect(created.toString(), isNot(contains(created.temporaryPassword)));

      final list = await repository.getCompanies(
        query: CompanySearchQuery('doña rosa'),
      );
      final company = list.items.single;
      expect(company.id, created.companyId);
      expect(company.isActive, isTrue);
      expect(company.usersCount, 1);
      // "Local principal" todavía sin correo bancario.
      expect(company.bankStatus, BankConnectionStatus.notConnected);
      expect(list.totalCount, 7);
    });

    test('rechaza nombre, cédula o usuario repetidos', () async {
      expect(
        repository.createCompany(_company(name: 'CAFE MONTAÑA')),
        throwsA(isA<CompanyNameTakenFailure>()),
      );
      expect(
        repository.createCompany(_company(legalId: '3-101-133005')),
        throwsA(isA<CompanyLegalIdTakenFailure>()),
      );
      expect(
        repository.createCompany(_company(username: 'admin')),
        throwsA(isA<UsernameTakenFailure>()),
      );
    });

    test('un usuario creado ya no se puede repetir', () async {
      await repository.createCompany(_company());
      expect(
        repository.createCompany(
          _company(name: 'Otra', legalId: '3-101-666666'),
        ),
        throwsA(isA<UsernameTakenFailure>()),
      );
    });
  });
}
