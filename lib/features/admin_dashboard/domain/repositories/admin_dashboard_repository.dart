import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/entities/admin_dashboard_entity.dart';

abstract interface class AdminDashboardRepository {
  /// Métricas, seguimientos y actividad reciente de la plataforma.
  /// Lanza [AdminDashboardFailure] si no se puede obtener.
  Future<AdminDashboardEntity> getDashboard();
}
