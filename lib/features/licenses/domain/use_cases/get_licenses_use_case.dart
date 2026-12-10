import 'package:sinpe_verify_admin_web/features/licenses/domain/entities/license_entity.dart';
import 'package:sinpe_verify_admin_web/features/licenses/domain/repositories/licenses_repository.dart';

class GetLicensesUseCase {
  final LicensesRepository _repository;

  const GetLicensesUseCase(this._repository);

  Future<List<LicenseEntity>> call() => _repository.getLicenses();
}
