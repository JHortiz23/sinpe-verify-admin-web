import 'package:sinpe_verify_admin_web/features/platform_users/domain/entities/platform_user_entity.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/repositories/platform_users_repository.dart';

/// Crea un administrador o empleado. Devuelve la contraseña temporal.
class CreatePlatformUserUseCase {
  final PlatformUsersRepository _repository;

  const CreatePlatformUserUseCase(this._repository);

  Future<String> call(PlatformUserDraft draft) => _repository.createUser(draft);
}
