import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/entities/platform_user_entity.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/repositories/platform_users_repository.dart';

class GetPlatformUsersUseCase {
  final PlatformUsersRepository _repository;

  const GetPlatformUsersUseCase(this._repository);

  Future<PlatformUserListEntity> call({
    required UserRole role,
    String query = '',
  }) => _repository.getUsers(role: role, query: query);
}
