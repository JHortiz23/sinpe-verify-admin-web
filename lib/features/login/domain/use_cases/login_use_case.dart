import 'package:sinpe_verify_admin_web/features/login/domain/entities/login_credentials_entity.dart';
import 'package:sinpe_verify_admin_web/features/login/domain/entities/login_result_entity.dart';
import 'package:sinpe_verify_admin_web/features/login/domain/repositories/login_repository.dart';

class LoginUseCase {
  final LoginRepository _repository;

  const LoginUseCase(this._repository);

  Future<LoginResultEntity> call(LoginCredentialsEntity credentials) =>
      _repository.login(credentials);
}
