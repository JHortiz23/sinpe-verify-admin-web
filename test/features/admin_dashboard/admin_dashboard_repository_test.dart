import 'package:flutter_test/flutter_test.dart';
import 'package:sinpe_verify_admin_web/core/entities/bank_connection_status.dart';
import 'package:sinpe_verify_admin_web/core/entities/license.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/data/datasources/admin_dashboard_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/data/models/admin_dashboard_model.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/data/repositories/admin_dashboard_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/entities/follow_up_entity.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/errors/admin_dashboard_failure.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/value_objects/audit_action.dart';

class _FailingDataSource implements AdminDashboardDataSource {
  @override
  Future<AdminDashboardModel> getDashboard() async =>
      throw Exception('network');
}

class _JsonDataSource implements AdminDashboardDataSource {
  _JsonDataSource(this.json);
  final Map<String, dynamic> json;

  @override
  Future<AdminDashboardModel> getDashboard() async =>
      AdminDashboardModel.fromJson(json);
}

void main() {
  final now = DateTime.utc(2026, 11, 30, 16, 50); // 10:50 en Costa Rica
  final repository = AdminDashboardRepositoryImpl(
    AdminDashboardMockDataSource(now: () => now),
  );

  test('convierte las métricas del mock', () async {
    final stats = (await repository.getDashboard()).stats;
    expect(stats.companiesTotal, 6);
    expect(stats.companiesActive, 5);
    expect(stats.companiesSuspended, 1);
    expect(stats.transactionsTotal, 15077);
    expect(stats.licensesExpiringSoon, 2);
    expect(stats.companiesBankDown, 2);
  });

  test('seguimientos: tipos y urgencia', () async {
    final items = (await repository.getDashboard()).followUps;
    expect(items, hasLength(5));

    final expiring = items[0] as LicenseExpiringFollowUp;
    expect(expiring.companyName, 'Café Montaña');
    expect(expiring.plan, LicensePlan.enterprise);
    expect(expiring.daysRemaining, 12);
    expect(expiring.severity, FollowUpSeverity.warning);

    expect(
      (items[2] as BankConnectionFollowUp).issue,
      BankConnectionStatus.expired,
    );
    expect(items[2].severity, FollowUpSeverity.critical);
    expect(
      (items[3] as BankConnectionFollowUp).issue,
      BankConnectionStatus.syncError,
    );
    expect(items[3].severity, FollowUpSeverity.warning);
    expect(items[4], isA<LicenseInactiveFollowUp>());
    expect(items[4].severity, FollowUpSeverity.critical);
  });

  test('actividad: más reciente primero, Sistema sin actor', () async {
    final activity = (await repository.getDashboard()).recentActivity;
    expect(activity, hasLength(7));
    expect(activity.first.action, AuditAction.login);
    for (var i = 1; i < activity.length; i++) {
      expect(activity[i - 1].createdAt.isAfter(activity[i].createdAt), isTrue);
    }
    final expired = activity.firstWhere(
      (a) => a.action == AuditAction.licenseExpired,
    );
    expect(expired.isSystem, isTrue);
  });

  test('omite seguimientos y actividad que no reconoce', () async {
    final repo = AdminDashboardRepositoryImpl(
      _JsonDataSource({
        'stats': {'companies_total': 1},
        'follow_ups': [
          {'type': 'something_new', 'company_id': 'c', 'company_name': 'X'},
          {
            'type': 'bank_connection',
            'company_id': 'c',
            'company_name': 'X',
            'bank_status': 'weird',
          },
          {
            'type': 'bank_connection',
            'company_id': 'c',
            'company_name': 'X',
            'bank_status': 'disconnected',
          },
        ],
        'recent_activity': [
          {
            'id': '1',
            'action': 'NOT VALID',
            'created_at': '2026-11-30T10:00:00Z',
          },
          {
            'id': '2',
            'action': 'company.renamed',
            'detail': ['X'],
            'created_at': '2026-11-30T10:00:00Z',
          },
        ],
      }),
    );
    final dashboard = await repo.getDashboard();
    expect(dashboard.stats.companiesTotal, 1);
    expect(dashboard.stats.usersActive, 0);
    expect(dashboard.followUps, hasLength(1));
    expect(dashboard.recentActivity.single.action.value, 'company.renamed');
  });

  test('un error del datasource se convierte en AdminDashboardLoadFailure', () {
    final repo = AdminDashboardRepositoryImpl(_FailingDataSource());
    expect(repo.getDashboard(), throwsA(isA<AdminDashboardLoadFailure>()));
  });
}
