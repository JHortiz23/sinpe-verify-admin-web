import 'package:flutter_test/flutter_test.dart';
import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/features/login/data/datasources/login_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/login/data/repositories/login_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/login/domain/entities/login_credentials_entity.dart';
import 'package:sinpe_verify_admin_web/features/login/domain/errors/login_failure.dart';
import 'package:sinpe_verify_admin_web/features/login/domain/value_objects/username.dart';

void main() {
  const repository = LoginRepositoryImpl(LoginMockDataSource());

  Future<AppUser> login(String username, String password) => repository.login(
        LoginCredentialsEntity(username: Username(username), password: password),
      );

  test('los tres usuarios de prueba entran con la contraseña 123', () async {
    expect((await login('superadmin', '123')).role, UserRole.superAdmin);
    expect((await login('admin', '123')).role, UserRole.admin);
    expect((await login('Empleado', '123')).role, UserRole.employee);
  });

  test('contraseña incorrecta o usuario inexistente fallan', () async {
    expect(login('admin', '1234'), throwsA(isA<LoginInvalidCredentialsFailure>()));
    expect(login('nadie', '123'), throwsA(isA<LoginInvalidCredentialsFailure>()));
  });
}
