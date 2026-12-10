import 'package:sinpe_verify_admin_web/features/platform_users/domain/repositories/platform_users_repository.dart';

/// Genera una contraseña temporal. Devuelve la contraseña (se muestra una vez).
class ResetPlatformUserPasswordUseCase {
  final PlatformUsersRepository _repository;

  const ResetPlatformUserPasswordUseCase(this._repository);

  Future<String> call(String userId) => _repository.resetPassword(userId);
}
