sealed class SideMenuFailure implements Exception {
  final String message;
  const SideMenuFailure(this.message);

  @override
  String toString() => '$runtimeType: $message';
}

/// No se pudo obtener el menú (ej. error de red al venir de la base).
class SideMenuLoadFailure extends SideMenuFailure {
  const SideMenuLoadFailure([super.message = 'Could not load the side menu']);
}
