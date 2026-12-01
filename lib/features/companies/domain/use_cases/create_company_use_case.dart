import 'package:sinpe_verify_admin_web/features/companies/domain/entities/created_company_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/new_company_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/repositories/companies_repository.dart';

/// Alta de un comercio con su licencia y su administrador inicial.
class CreateCompanyUseCase {
  final CompaniesRepository _repository;

  const CreateCompanyUseCase(this._repository);

  Future<CreatedCompanyEntity> call(NewCompanyEntity company) =>
      _repository.createCompany(company);
}
