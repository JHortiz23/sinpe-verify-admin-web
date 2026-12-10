import 'package:sinpe_verify_admin_web/core/value_objects/audit_action.dart';
import 'package:sinpe_verify_admin_web/features/platform_activity/domain/entities/platform_activity_page_entity.dart';
import 'package:sinpe_verify_admin_web/features/platform_activity/domain/repositories/platform_activity_repository.dart';

class GetPlatformActivityUseCase {
  final PlatformActivityRepository _repository;

  const GetPlatformActivityUseCase(this._repository);

  Future<PlatformActivityPageEntity> call({
    AuditAction? action,
    int offset = 0,
    int limit = 25,
  }) => _repository.getActivity(action: action, offset: offset, limit: limit);
}
