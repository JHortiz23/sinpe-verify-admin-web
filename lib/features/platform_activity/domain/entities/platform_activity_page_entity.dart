import 'package:sinpe_verify_admin_web/core/entities/platform_activity_entity.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/audit_action.dart';

/// Una página de la auditoría de plataforma.
class PlatformActivityPageEntity {
  /// Registros de esta página, el más reciente primero.
  final List<PlatformActivityEntity> items;

  /// Cuántos registros cumplen el filtro en total (para "Cargar más").
  final int total;

  /// Acciones que existen en toda la auditoría (para los filtros), sin
  /// importar el filtro aplicado.
  final List<AuditAction> availableActions;

  const PlatformActivityPageEntity({
    required this.items,
    required this.total,
    required this.availableActions,
  });
}
