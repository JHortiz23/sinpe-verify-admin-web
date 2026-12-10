import 'package:sinpe_verify_admin_web/core/entities/platform_activity_entity.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/audit_action.dart';
import 'package:sinpe_verify_admin_web/features/platform_activity/domain/entities/platform_activity_page_entity.dart';

/// Registro de `audit_logs` (scope `platform`).
class AuditLogModel {
  final String id;
  final String action;
  final String? actorName;
  final List<String> detail;
  final DateTime createdAt;

  const AuditLogModel({
    required this.id,
    required this.action,
    required this.actorName,
    required this.detail,
    required this.createdAt,
  });

  factory AuditLogModel.fromJson(Map<String, dynamic> json) => AuditLogModel(
    id: json['id'] as String,
    action: json['action'] as String,
    actorName: json['actor_name'] as String?,
    detail: [
      for (final d in (json['detail'] as List<dynamic>? ?? const []))
        if (d is String && d.trim().isNotEmpty) d,
    ],
    createdAt: DateTime.parse(json['created_at'] as String).toUtc(),
  );

  /// Nulo si la acción no tiene un formato válido (se omite).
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

/// Respuesta paginada: `items`, `total` y `actions` (acciones que existen).
class AuditLogPageModel {
  final List<AuditLogModel> items;
  final int total;
  final List<String> actions;

  const AuditLogPageModel({
    required this.items,
    required this.total,
    required this.actions,
  });

  factory AuditLogPageModel.fromJson(Map<String, dynamic> json) =>
      AuditLogPageModel(
        items: (json['items'] as List<dynamic>? ?? const [])
            .cast<Map<String, dynamic>>()
            .map(AuditLogModel.fromJson)
            .toList(),
        total: (json['total'] as num?)?.toInt() ?? 0,
        actions: (json['actions'] as List<dynamic>? ?? const [])
            .whereType<String>()
            .toList(),
      );

  PlatformActivityPageEntity toEntity() => PlatformActivityPageEntity(
    items: [for (final i in items) ?i.toEntity()],
    total: total,
    availableActions: [
      for (final a in actions)
        if (AuditAction.isValid(a)) AuditAction(a),
    ],
  );
}
