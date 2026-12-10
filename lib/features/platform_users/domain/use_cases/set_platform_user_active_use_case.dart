import 'package:sinpe_verify_admin_web/features/platform_users/domain/repositories/platform_users_repository.dart';

/// Activa o desactiva un usuario (desactivado = no puede ingresar).
class SetPlatformUserActiveUseCase {
  final PlatformUsersRepository _repository;

  const SetPlatformUserActiveUseCase(this._repository);

  Future<void> call(String userId, {required bool active}) =>
      _repository.setActive(userId, active: active);
}
