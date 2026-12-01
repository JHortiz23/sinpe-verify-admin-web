sealed class CompaniesFailure implements Exception {
  final String message;
  const CompaniesFailure(this.message);

  @override
  String toString() => '$runtimeType: $message';
}

/// No se pudo obtener el listado (ej. error de red).
class CompaniesLoadFailure extends CompaniesFailure {
  const CompaniesLoadFailure([super.message = 'Could not load the companies']);
}

/// No se pudo suspender, reactivar o revocar accesos.
class CompaniesActionFailure extends CompaniesFailure {
  const CompaniesActionFailure([
    super.message = 'Could not complete the company action',
  ]);
}

/// La compañía ya no existe.
class CompanyNotFoundFailure extends CompaniesFailure {
  const CompanyNotFoundFailure([super.message = 'Company not found']);
}
