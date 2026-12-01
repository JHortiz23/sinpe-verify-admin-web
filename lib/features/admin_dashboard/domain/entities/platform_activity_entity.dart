import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/value_objects/audit_action.dart';

/// Registro de la auditoría de plataforma (`audit_logs` con scope `platform`).
class PlatformActivityEntity {
  final String id;
  final AuditAction action;

  /// Quién hizo la acción. Nulo = Sistema (ej. una licencia que venció sola).
  final String? actorName;

  /// Datos de la acción ya resueltos por el servidor, en orden
  /// (ej. compañía, usuario, motivo). Se muestran separados por " · ".
  final List<String> details;

  /// Fecha en UTC.
  final DateTime createdAt;

  const PlatformActivityEntity({
    required this.id,
    required this.action,
    required this.actorName,
    required this.details,
    required this.createdAt,
  });

  bool get isSystem => actorName == null;
}
