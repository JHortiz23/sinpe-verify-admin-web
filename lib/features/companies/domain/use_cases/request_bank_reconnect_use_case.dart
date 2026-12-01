import 'package:sinpe_verify_admin_web/features/companies/domain/repositories/companies_repository.dart';

/// Avisa a los administradores del comercio que reconecten el correo bancario.
class RequestBankReconnectUseCase {
  final CompaniesRepository _repository;

  const RequestBankReconnectUseCase(this._repository);

  Future<void> call(String companyId) =>
      _repository.requestBankReconnect(companyId);
}
