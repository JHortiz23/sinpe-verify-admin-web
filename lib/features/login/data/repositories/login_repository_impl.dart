import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/features/login/data/datasources/login_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/login/domain/entities/login_credentials_entity.dart';
import 'package:sinpe_verify_admin_web/features/login/domain/errors/login_failure.dart';
import 'package:sinpe_verify_admin_web/features/login/domain/repositories/login_repository.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginDataSource _dataSource;

  const LoginRepositoryImpl(this._dataSource);

  @override
  Future<AppUser> login(LoginCredentialsEntity credentials) async {
    final model = await _dataSource.login(
      username: credentials.username.value,
      password: credentials.password,
    );
    if (model == null) throw const LoginInvalidCredentialsFailure();
    return model.toEntity();
  }
}
