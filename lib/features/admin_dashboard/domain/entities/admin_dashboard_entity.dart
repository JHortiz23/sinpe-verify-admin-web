import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/entities/follow_up_entity.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/entities/platform_activity_entity.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/entities/platform_stats_entity.dart';

/// Todo lo que muestra el dashboard del Super Admin. Viene en una sola
/// respuesta (hoy datos de prueba, mañana un endpoint).
class AdminDashboardEntity {
  final PlatformStatsEntity stats;
  final List<FollowUpEntity> followUps;
  final List<PlatformActivityEntity> recentActivity;

  const AdminDashboardEntity({
    required this.stats,
    required this.followUps,
    required this.recentActivity,
  });
}
