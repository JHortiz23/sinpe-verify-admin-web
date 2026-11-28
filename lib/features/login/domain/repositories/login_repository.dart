import 'package:sinpe_verify_admin_web/features/login/domain/entities/login_credentials_entity.dart';
import 'package:sinpe_verify_admin_web/features/login/domain/entities/login_result_entity.dart';

abstract interface class LoginRepository {
  /// Lanza una [LoginFailure] si el acceso está bloqueado.
  Future<LoginResultEntity> login(LoginCredentialsEntity credentials);
}
