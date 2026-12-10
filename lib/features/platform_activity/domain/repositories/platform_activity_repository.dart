import 'package:sinpe_verify_admin_web/core/value_objects/audit_action.dart';
import 'package:sinpe_verify_admin_web/features/platform_activity/domain/entities/platform_activity_page_entity.dart';

abstract interface class PlatformActivityRepository {
  /// Auditoría de plataforma, la más reciente primero. [action] nulo =
  /// todas. Paginada con [offset] y [limit] (la auditoría crece sin límite).
  /// Lanza [PlatformActivityFailure] si no se puede obtener.
  Future<PlatformActivityPageEntity> getActivity({
    AuditAction? action,
    int offset = 0,
    int limit = 25,
  });
}
