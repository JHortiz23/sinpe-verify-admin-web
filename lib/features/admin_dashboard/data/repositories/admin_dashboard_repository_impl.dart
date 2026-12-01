import 'package:sinpe_verify_admin_web/features/admin_dashboard/data/datasources/admin_dashboard_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/entities/admin_dashboard_entity.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/errors/admin_dashboard_failure.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/repositories/admin_dashboard_repository.dart';

class AdminDashboardRepositoryImpl implements AdminDashboardRepository {
  final AdminDashboardDataSource _dataSource;

  const AdminDashboardRepositoryImpl(this._dataSource);

  /// Cuántos registros de actividad muestra el dashboard (el resto está en
  /// "Ver auditoría").
  static const int recentActivityLimit = 7;

  @override
  Future<AdminDashboardEntity> getDashboard() async {
    final AdminDashboardEntity dashboard;
    try {
      dashboard = (await _dataSource.getDashboard()).toEntity();
    } catch (_) {
      throw const AdminDashboardLoadFailure();
    }

    final activity = [...dashboard.recentActivity]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return AdminDashboardEntity(
      stats: dashboard.stats,
      followUps: dashboard.followUps,
      recentActivity: activity.take(recentActivityLimit).toList(),
    );
  }
}
