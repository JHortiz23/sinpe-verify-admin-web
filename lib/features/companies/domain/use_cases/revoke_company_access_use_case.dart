import 'package:sinpe_verify_admin_web/features/companies/domain/repositories/companies_repository.dart';

/// Cierra las sesiones de todos los usuarios de una compañía.
class RevokeCompanyAccessUseCase {
  final CompaniesRepository _repository;

  const RevokeCompanyAccessUseCase(this._repository);

  /// Devuelve cuántos usuarios tenían sesión abierta.
  Future<int> call(String companyId) =>
      _repository.revokeCompanyAccess(companyId);
}
