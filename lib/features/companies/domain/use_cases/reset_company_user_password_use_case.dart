import 'package:sinpe_verify_admin_web/features/companies/domain/repositories/companies_repository.dart';

/// Genera una contraseña temporal para un usuario del comercio.
class ResetCompanyUserPasswordUseCase {
  final CompaniesRepository _repository;

  const ResetCompanyUserPasswordUseCase(this._repository);

  /// Devuelve la contraseña temporal (se muestra una sola vez).
  Future<String> call(String companyId, String userId) =>
      _repository.resetUserPassword(companyId, userId);
}
