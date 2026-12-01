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

/// Ya existe una compañía con ese nombre comercial (paso 1).
class CompanyNameTakenFailure extends CompaniesFailure {
  const CompanyNameTakenFailure([
    super.message = 'A company with that name already exists',
  ]);
}

/// Ya existe una compañía con esa cédula jurídica (paso 1).
class CompanyLegalIdTakenFailure extends CompaniesFailure {
  const CompanyLegalIdTakenFailure([
    super.message = 'A company with that legal id already exists',
  ]);
}

/// El usuario del administrador inicial ya existe (paso 3).
class UsernameTakenFailure extends CompaniesFailure {
  const UsernameTakenFailure([super.message = 'Username already taken']);
}

/// No se pudo crear la compañía por otro motivo (ej. error de red).
class CompanyCreateFailure extends CompaniesFailure {
  const CompanyCreateFailure([super.message = 'Could not create the company']);
}
