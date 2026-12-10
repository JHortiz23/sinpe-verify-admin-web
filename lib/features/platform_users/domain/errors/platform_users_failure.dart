sealed class PlatformUsersFailure implements Exception {
  final String message;
  const PlatformUsersFailure(this.message);

  @override
  String toString() => '$runtimeType: $message';
}

/// No se pudo obtener el listado (ej. error de red).
class PlatformUsersLoadFailure extends PlatformUsersFailure {
  const PlatformUsersLoadFailure([super.message = 'Could not load the users']);
}

/// No se pudo completar una acción sobre un usuario.
class PlatformUsersActionFailure extends PlatformUsersFailure {
  const PlatformUsersActionFailure([
    super.message = 'Could not complete the user action',
  ]);
}

/// El usuario o la compañía ya no existen.
class PlatformUserNotFoundFailure extends PlatformUsersFailure {
  const PlatformUserNotFoundFailure([super.message = 'User not found']);
}

/// El nombre de usuario ya existe en la plataforma (debe ser único).
class PlatformUsernameTakenFailure extends PlatformUsersFailure {
  const PlatformUsernameTakenFailure([
    super.message = 'Username already taken',
  ]);
}

/// La licencia de la compañía no permite más usuarios activos.
class PlatformUserLimitReachedFailure extends PlatformUsersFailure {
  /// Usuarios activos que permite la licencia.
  final int maxUsers;

  const PlatformUserLimitReachedFailure(
    this.maxUsers, [
    super.message = 'The company license user limit was reached',
  ]);
}
