import 'package:sinpe_verify_admin_web/features/licenses/domain/repositories/licenses_repository.dart';

/// Renueva una licencia 12 meses. Devuelve el vencimiento nuevo.
class RenewLicenseUseCase {
  final LicensesRepository _repository;

  const RenewLicenseUseCase(this._repository);

  Future<DateTime> call(String companyId) =>
      _repository.renewLicense(companyId);
}
