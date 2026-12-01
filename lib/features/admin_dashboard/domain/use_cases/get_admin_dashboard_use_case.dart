import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/entities/admin_dashboard_entity.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/repositories/admin_dashboard_repository.dart';

class GetAdminDashboardUseCase {
  final AdminDashboardRepository _repository;

  const GetAdminDashboardUseCase(this._repository);

  Future<AdminDashboardEntity> call() => _repository.getDashboard();
}
