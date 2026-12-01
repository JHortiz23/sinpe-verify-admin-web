sealed class AdminDashboardFailure implements Exception {
  final String message;
  const AdminDashboardFailure(this.message);

  @override
  String toString() => '$runtimeType: $message';
}

/// No se pudo obtener la información del dashboard (ej. error de red).
class AdminDashboardLoadFailure extends AdminDashboardFailure {
  const AdminDashboardLoadFailure([
    super.message = 'Could not load the admin dashboard',
  ]);
}
