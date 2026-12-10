import 'package:sinpe_verify_admin_web/features/platform_users/domain/entities/platform_user_entity.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/repositories/platform_users_repository.dart';

/// Edita un usuario (y lo reasigna si cambia la compañía).
class UpdatePlatformUserUseCase {
  final PlatformUsersRepository _repository;

  const UpdatePlatformUserUseCase(this._repository);

  Future<void> call(String userId, PlatformUserDraft draft) =>
      _repository.updateUser(userId, draft);
}
