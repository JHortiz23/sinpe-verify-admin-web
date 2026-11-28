import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/features/login/domain/entities/login_credentials_entity.dart';

abstract interface class LoginRepository {
  /// Devuelve el usuario si el acceso es válido.
  /// Lanza una [LoginFailure] si el acceso está bloqueado.
  Future<AppUser> login(LoginCredentialsEntity credentials);
}
