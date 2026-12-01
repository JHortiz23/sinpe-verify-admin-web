import 'package:sinpe_verify_admin_web/features/admin_dashboard/data/models/follow_up_model.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/data/models/platform_activity_model.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/data/models/platform_stats_model.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/entities/admin_dashboard_entity.dart';

class AdminDashboardModel {
  final PlatformStatsModel stats;
  final List<FollowUpModel> followUps;
  final List<PlatformActivityModel> recentActivity;

  const AdminDashboardModel({
    required this.stats,
    required this.followUps,
    required this.recentActivity,
  });

  factory AdminDashboardModel.fromJson(Map<String, dynamic> json) {
    List<Map<String, dynamic>> list(String key) =>
        (json[key] as List<dynamic>? ?? const []).cast<Map<String, dynamic>>();

    return AdminDashboardModel(
      stats: PlatformStatsModel.fromJson(
        json['stats'] as Map<String, dynamic>? ?? const {},
      ),
      followUps: list('follow_ups').map(FollowUpModel.fromJson).toList(),
      recentActivity: list('recent_activity')
          .map(PlatformActivityModel.fromJson)
          .toList(),
    );
  }

  /// Omite los seguimientos y registros que no se reconocen.
  AdminDashboardEntity toEntity() => AdminDashboardEntity(
    stats: stats.toEntity(),
    followUps: [for (final f in followUps) ?f.toEntity()],
    recentActivity: [for (final a in recentActivity) ?a.toEntity()],
  );
}
