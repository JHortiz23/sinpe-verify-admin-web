/// Bloqueos de acceso definidos en el SPEC, en el orden en que se revisan:
/// credenciales → usuario activo → compañía activa → licencia activa.
/// Cada uno debe mostrar su propio mensaje en la UI, nunca uno genérico.
sealed class LoginFailure implements Exception {
  final String message;
  const LoginFailure(this.message);

  @override
  String toString() => '$runtimeType: $message';
}

class LoginInvalidCredentialsFailure extends LoginFailure {
  const LoginInvalidCredentialsFailure([super.message = 'Invalid username or password']);
}

class LoginUserInactiveFailure extends LoginFailure {
  const LoginUserInactiveFailure([super.message = 'User is inactive']);
}

class LoginCompanySuspendedFailure extends LoginFailure {
  const LoginCompanySuspendedFailure([super.message = 'Company is suspended']);
}

class LoginLicenseInactiveFailure extends LoginFailure {
  const LoginLicenseInactiveFailure([super.message = 'License is expired or cancelled']);
}
