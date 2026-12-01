import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/entities/platform_activity_entity.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/value_objects/audit_action.dart';

class PlatformActivityModel {
  final String id;
  final String action;
  final String? actorName;
  final List<String> detail;
  final DateTime createdAt;

  const PlatformActivityModel({
    required this.id,
    required this.action,
    required this.actorName,
    required this.detail,
    required this.createdAt,
  });

  factory PlatformActivityModel.fromJson(Map<String, dynamic> json) =>
      PlatformActivityModel(
        id: json['id'] as String,
        action: json['action'] as String,
        actorName: json['actor_name'] as String?,
        detail: [
          for (final d in (json['detail'] as List<dynamic>? ?? const []))
            if (d is String && d.trim().isNotEmpty) d,
        ],
        createdAt: DateTime.parse(json['created_at'] as String).toUtc(),
      );

  /// Nulo si la acción no tiene un formato válido.
  PlatformActivityEntity? toEntity() {
    if (!AuditAction.isValid(action)) return null;
    return PlatformActivityEntity(
      id: id,
      action: AuditAction(action),
      actorName: actorName,
      details: detail,
      createdAt: createdAt,
    );
  }
}
