import 'package:sinpe_verify_admin_web/features/platform_users/domain/entities/platform_user_entity.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/repositories/platform_users_repository.dart';

/// Compañías para el selector "Compañía asignada".
class GetCompanyOptionsUseCase {
  final PlatformUsersRepository _repository;

  const GetCompanyOptionsUseCase(this._repository);

  Future<List<CompanyOptionEntity>> call() => _repository.getCompanyOptions();
}
