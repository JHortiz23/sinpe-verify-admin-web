import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/entities/platform_user_entity.dart';

/// Todos los métodos lanzan [PlatformUsersFailure] si fallan.
abstract interface class PlatformUsersRepository {
  /// Usuarios de un rol, filtrados por nombre, usuario, correo o compañía.
  Future<PlatformUserListEntity> getUsers({
    required UserRole role,
    String query = '',
  });

  /// Compañías que se pueden asignar a un usuario.
  Future<List<CompanyOptionEntity>> getCompanyOptions();

  /// Crea el usuario con contraseña temporal y la devuelve (se muestra una
  /// sola vez). Un empleado queda asignado a todos los locales de su
  /// compañía (SPEC R8: al menos uno); el Administrador los ajusta después.
  Future<String> createUser(PlatformUserDraft draft);

  /// Guarda cambios; si cambia la compañía, reasigna al usuario.
  Future<void> updateUser(String userId, PlatformUserDraft draft);

  /// Devuelve la contraseña temporal nueva.
  Future<String> resetPassword(String userId);

  Future<void> setActive(String userId, {required bool active});

  /// Cierra todas las sesiones abiertas del usuario.
  Future<void> revokeSessions(String userId);
}
