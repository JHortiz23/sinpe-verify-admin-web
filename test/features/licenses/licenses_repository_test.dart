import 'package:flutter_test/flutter_test.dart';
import 'package:sinpe_verify_admin_web/core/entities/license.dart';
import 'package:sinpe_verify_admin_web/core/mock/platform_mock_db.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/audit_action.dart';
import 'package:sinpe_verify_admin_web/features/companies/data/datasources/companies_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/companies/data/repositories/companies_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/licenses/data/datasources/licenses_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/licenses/data/repositories/licenses_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/licenses/domain/entities/license_entity.dart';
import 'package:sinpe_verify_admin_web/features/licenses/domain/errors/licenses_failure.dart';

void main() {
  final now = DateTime.utc(2026, 12, 9, 16, 0); // 10:00 en Costa Rica
  final repository = LicensesRepositoryImpl(
    LicensesMockDataSource(now: () => now),
  );

  setUp(PlatformMockDb.reset);

  test('ordenadas por vencimiento, la vencida primero', () async {
    final licenses = await repository.getLicenses();
    expect(licenses.map((l) => l.companyName).toList(), [
      'Farmacia San Rafael',
      'Café Montaña',
      'Salón Bella Vista',
      'Ferretería Los Pinos',
      'Panadería La Esquina',
      'Soda El Rinconcito',
    ]);
    expect(licenses.first.status, LicenseStatus.expired);
    expect(licenses.first.daysRemaining(now), -8);
  });

  test('se resaltan las activas que vencen en 30 días o menos', () async {
    final licenses = await repository.getLicenses();
    final soon = licenses
        .where((l) => l.expiresSoon(now))
        .map((l) => l.companyName);
    expect(soon, ['Café Montaña', 'Salón Bella Vista']);
  });

  test('renovar: +12 meses desde el vencimiento si sigue vigente', () async {
    final before = (await repository.getLicenses()).firstWhere(
      (l) => l.companyName == 'Café Montaña',
    );
    final expected = before.renewedEndsAt(now);
    final newEnd = await repository.renewLicense(before.companyId);
    expect(newEnd, expected);
    expect(newEnd.year, before.endsAt.year + 1);
  });

  test('renovar una vencida: +12 meses desde hoy y queda activa', () async {
    final newEnd = await repository.renewLicense('co-04');
    expect(newEnd, DateTime.utc(2027, 12, 9, 16, 0));

    final farmacia = (await repository.getLicenses()).firstWhere(
      (l) => l.companyId == 'co-04',
    );
    expect(farmacia.status, LicenseStatus.active);

    // La misma base: el detalle de compañía ve la renovación en su auditoría.
    final detail = await CompaniesRepositoryImpl(
      CompaniesMockDataSource(now: () => now),
    ).getCompanyDetail('co-04');
    expect(detail.activity.first.action, AuditAction.licenseRenewed);
  });

  test('una compañía inexistente da LicenseRenewFailure', () {
    expect(
      repository.renewLicense('nope'),
      throwsA(isA<LicenseRenewFailure>()),
    );
  });

  test('una cancelada se renueva desde hoy', () {
    final cancelled = LicenseEntity(
      companyId: 'x',
      companyName: 'X',
      plan: LicensePlan.basic,
      status: LicenseStatus.cancelled,
      startsAt: DateTime.utc(2026),
      endsAt: DateTime.utc(2027, 6, 1),
      maxUsers: 3,
      maxLocations: 1,
    );
    expect(cancelled.renewedEndsAt(now), DateTime.utc(2027, 12, 9, 16, 0));
    expect(cancelled.expiresSoon(now), isFalse);
  });
}
