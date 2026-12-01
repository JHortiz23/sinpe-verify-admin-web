import 'package:flutter_test/flutter_test.dart';
import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/core/entities/bank_connection_status.dart';
import 'package:sinpe_verify_admin_web/core/entities/license.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/audit_action.dart';
import 'package:sinpe_verify_admin_web/features/companies/data/datasources/companies_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/companies/data/repositories/companies_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_detail_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/errors/companies_failure.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/company_detail_tab.dart';

void main() {
  final now = DateTime.utc(2026, 12, 1, 16, 0); // 10:00 en Costa Rica
  final repository = CompaniesRepositoryImpl(
    CompaniesMockDataSource(now: () => now),
  );

  setUp(CompaniesMockDataSource.reset);

  test('el detalle trae métricas, usuarios, locales y actividad', () async {
    final d = await repository.getCompanyDetail('co-01');
    expect(d.company.name, 'Panadería La Esquina');
    expect(d.transactionsTotal, 4210);
    expect(d.users, hasLength(4));
    expect(d.activeUsersCount, 3);
    expect(d.maxUsers, 8);
    expect(d.locations.map((l) => l.name), [
      'San Pedro',
      'Curridabat',
      'Escazú',
    ]);
    expect(d.locations.last.bankStatus, BankConnectionStatus.notConnected);
    // Escazú sin conectar: se puede avisar al comercio.
    expect(d.hasBankIssues, isTrue);
    // El listado muestra el peor estado entre los locales configurados.
    expect(d.company.bankStatus, BankConnectionStatus.connected);
    expect(
      d.users.firstWhere((u) => u.username == 'rocio').role,
      UserRole.admin,
    );
  });

  test('una compañía inexistente da CompanyNotFoundFailure', () {
    expect(
      repository.getCompanyDetail('no-existe'),
      throwsA(isA<CompanyNotFoundFailure>()),
    );
  });

  test('suspender queda en la auditoría de la compañía', () async {
    await repository.suspendCompany('co-02');
    final d = await repository.getCompanyDetail('co-02');
    expect(d.company.status, CompanyStatus.suspended);
    expect(d.activity.first.action, AuditAction.companySuspended);
    expect(d.activity.first.actorName, 'Marcela Vega');
  });

  test('renovar suma 12 meses y deja la licencia activa', () async {
    // Farmacia: licencia vencida hace 8 días → se renueva desde hoy.
    final newEnd = await repository.renewLicense('co-04');
    expect(newEnd.year, 2027);
    final d = await repository.getCompanyDetail('co-04');
    expect(d.company.licenseStatus, LicenseStatus.active);
    expect(d.activity.first.action, AuditAction.licenseRenewed);
  });

  test('cancelar la licencia', () async {
    await repository.cancelLicense('co-06');
    final d = await repository.getCompanyDetail('co-06');
    expect(d.company.licenseStatus, LicenseStatus.cancelled);
  });

  test(
    'actualizar la licencia; vencida con fecha futura vuelve a activa',
    () async {
      await repository.updateLicense(
        'co-04',
        CompanyLicenseUpdate(
          plan: LicensePlan.enterprise,
          endsAt: DateTime.utc(2027, 6, 1),
          maxUsers: 15,
          maxLocations: 10,
        ),
      );
      final d = await repository.getCompanyDetail('co-04');
      expect(d.company.licensePlan, LicensePlan.enterprise);
      expect(d.company.licenseStatus, LicenseStatus.active);
      expect(d.maxUsers, 15);
    },
  );

  test('reglas de la licencia: límites no menores a lo que ya usa', () async {
    final d = await repository.getCompanyDetail('co-01');
    CompanyLicenseUpdate update({
      int users = 8,
      int locations = 3,
      DateTime? end,
    }) => CompanyLicenseUpdate(
      plan: LicensePlan.pro,
      endsAt: end ?? DateTime.utc(2027, 6, 1),
      maxUsers: users,
      maxLocations: locations,
    );

    expect(d.validateLicenseUpdate(update()), isNull);
    expect(
      d.validateLicenseUpdate(update(users: 2)),
      CompanyLicenseUpdateError.usersBelowActive,
    );
    expect(
      d.validateLicenseUpdate(update(locations: 2)),
      CompanyLicenseUpdateError.locationsBelowCurrent,
    );
    expect(
      d.validateLicenseUpdate(update(end: d.licenseStartsAt)),
      CompanyLicenseUpdateError.endBeforeStart,
    );
  });

  test('restablecer clave y desactivar usuario', () async {
    final password = await repository.resetUserPassword('co-01', 'u-02');
    expect(password, matches(RegExp(r'^Sv\d{4}![a-z]$')));

    await repository.setUserActive('co-01', 'u-02', active: false);
    final d = await repository.getCompanyDetail('co-01');
    final diego = d.users.firstWhere((u) => u.id == 'u-02');
    expect(diego.isActive, isFalse);
    expect(diego.mustChangePassword, isTrue);
    expect(d.activeUsersCount, 2);
  });

  test('un usuario inexistente da CompanyNotFoundFailure', () {
    expect(
      repository.setUserActive('co-01', 'nadie', active: false),
      throwsA(isA<CompanyNotFoundFailure>()),
    );
  });

  test('la pestaña se lee de la URL; si no existe, Resumen', () {
    expect(CompanyDetailTab.fromQuery('license'), CompanyDetailTab.license);
    expect(
      CompanyDetailTab.fromQuery('bank_connections'),
      CompanyDetailTab.bankConnections,
    );
    expect(CompanyDetailTab.fromQuery('otra'), CompanyDetailTab.summary);
    expect(CompanyDetailTab.fromQuery(null), CompanyDetailTab.summary);
  });
}
