import 'package:flutter_test/flutter_test.dart';
import 'package:sinpe_verify_admin_web/core/mock/platform_mock_db.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/audit_action.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/data/datasources/admin_dashboard_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/data/repositories/admin_dashboard_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/licenses/data/datasources/licenses_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/licenses/data/repositories/licenses_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/platform_activity/data/datasources/platform_activity_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/platform_activity/data/repositories/platform_activity_repository_impl.dart';

void main() {
  final now = DateTime.utc(2026, 12, 9, 16, 0);
  final repository = PlatformActivityRepositoryImpl(
    PlatformActivityMockDataSource(now: () => now),
  );

  setUp(PlatformMockDb.reset);

  test('toda la auditoría, la más reciente primero', () async {
    final page = await repository.getActivity();
    expect(page.total, 10);
    expect(page.items.first.action, AuditAction.login);
    for (var i = 1; i < page.items.length; i++) {
      expect(
        page.items[i - 1].createdAt.isBefore(page.items[i].createdAt),
        isFalse,
      );
    }
    // El vencimiento automático lo registra el Sistema (sin actor).
    expect(
      page.items
          .firstWhere((a) => a.action == AuditAction.licenseExpired)
          .isSystem,
      isTrue,
    );
  });

  test('filtra por acción; los filtros disponibles no cambian', () async {
    final all = await repository.getActivity();
    final created = await repository.getActivity(
      action: AuditAction.companyCreated,
    );
    expect(created.total, 3);
    expect(
      created.items.every((a) => a.action == AuditAction.companyCreated),
      isTrue,
    );
    expect(created.availableActions, all.availableActions);
    expect(all.availableActions.first, AuditAction.login);
  });

  test('pagina con offset y limit', () async {
    final first = await repository.getActivity(limit: 4);
    final second = await repository.getActivity(offset: 4, limit: 4);
    expect(first.items, hasLength(4));
    expect(second.items, hasLength(4));
    expect(first.total, 10);
    expect(second.items.first.id, isNot(first.items.last.id));
  });

  test('lo hecho en otra pantalla aparece aquí y en el dashboard', () async {
    await LicensesRepositoryImpl(LicensesMockDataSource(now: () => now))
        .renewLicense('co-04');

    final page = await repository.getActivity();
    expect(page.total, 11);
    expect(page.items.first.action, AuditAction.licenseRenewed);

    final dashboard = await AdminDashboardRepositoryImpl(
      AdminDashboardMockDataSource(now: () => now),
    ).getDashboard();
    expect(dashboard.recentActivity.first.action, AuditAction.licenseRenewed);
  });
}
