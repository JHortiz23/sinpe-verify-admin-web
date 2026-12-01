import 'package:sinpe_verify_admin_web/features/companies/domain/repositories/companies_repository.dart';

/// Activa o desactiva un usuario del comercio (desactivado = no puede ingresar).
class SetCompanyUserActiveUseCase {
  final CompaniesRepository _repository;

  const SetCompanyUserActiveUseCase(this._repository);

  Future<void> call(String companyId, String userId, {required bool active}) =>
      _repository.setUserActive(companyId, userId, active: active);
}
