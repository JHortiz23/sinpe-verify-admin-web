import 'package:sinpe_verify_admin_web/features/platform_users/domain/repositories/platform_users_repository.dart';

/// Cierra todas las sesiones abiertas de un usuario.
class RevokePlatformUserSessionsUseCase {
  final PlatformUsersRepository _repository;

  const RevokePlatformUserSessionsUseCase(this._repository);

  Future<void> call(String userId) => _repository.revokeSessions(userId);
}
