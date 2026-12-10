sealed class LicensesFailure implements Exception {
  final String message;
  const LicensesFailure(this.message);

  @override
  String toString() => '$runtimeType: $message';
}

/// No se pudo obtener el listado (ej. error de red).
class LicensesLoadFailure extends LicensesFailure {
  const LicensesLoadFailure([super.message = 'Could not load the licenses']);
}

/// No se pudo renovar la licencia.
class LicenseRenewFailure extends LicensesFailure {
  const LicenseRenewFailure([super.message = 'Could not renew the license']);
}
