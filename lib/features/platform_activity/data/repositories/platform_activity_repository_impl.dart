import 'package:sinpe_verify_admin_web/core/value_objects/audit_action.dart';
import 'package:sinpe_verify_admin_web/features/platform_activity/data/datasources/platform_activity_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/platform_activity/domain/entities/platform_activity_page_entity.dart';
import 'package:sinpe_verify_admin_web/features/platform_activity/domain/errors/platform_activity_failure.dart';
import 'package:sinpe_verify_admin_web/features/platform_activity/domain/repositories/platform_activity_repository.dart';

class PlatformActivityRepositoryImpl implements PlatformActivityRepository {
  final PlatformActivityDataSource _dataSource;

  const PlatformActivityRepositoryImpl(this._dataSource);

  @override
  Future<PlatformActivityPageEntity> getActivity({
    AuditAction? action,
    int offset = 0,
    int limit = 25,
  }) async {
    try {
      final page = await _dataSource.getActivity(
        action: action?.value,
        offset: offset,
        limit: limit,
      );
      return page.toEntity();
    } catch (_) {
      throw const PlatformActivityLoadFailure();
    }
  }
}
