import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_detail_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/created_company_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/new_company_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_list_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/value_objects/company_search_query.dart';

/// Todos los métodos lanzan [CompaniesFailure] si fallan.
abstract interface class CompaniesRepository {
  /// Compañías filtradas por estado (nulo = todas) y por nombre o ID.
  Future<CompanyListEntity> getCompanies({
    CompanyStatus? status,
    CompanySearchQuery query = CompanySearchQuery.empty,
  });

  /// Bloquea el ingreso de todos los usuarios de la compañía.
  Future<void> suspendCompany(String companyId);

  Future<void> reactivateCompany(String companyId);

  /// Cierra las sesiones abiertas de todos sus usuarios. Devuelve cuántos
  /// usuarios tenían sesión.
  Future<int> revokeCompanyAccess(String companyId);

  /// Crea la compañía, su licencia, el "Local principal" (sin correo
  /// conectado) y el administrador inicial con contraseña temporal.
  ///
  /// Lanza [CompanyNameTakenFailure], [CompanyLegalIdTakenFailure],
  /// [UsernameTakenFailure] o [CompanyCreateFailure].
  Future<CreatedCompanyEntity> createCompany(NewCompanyEntity company);

  // ** Detalle ** //

  /// Lanza [CompanyNotFoundFailure] si no existe o [CompaniesLoadFailure].
  Future<CompanyDetailEntity> getCompanyDetail(String companyId);

  Future<void> updateLicense(String companyId, CompanyLicenseUpdate update);

  /// Suma 12 meses desde el vencimiento (o desde hoy si ya venció) y deja la
  /// licencia activa. Devuelve el vencimiento nuevo.
  Future<DateTime> renewLicense(String companyId);

  /// Los usuarios no pueden ingresar hasta que se emita una licencia nueva.
  Future<void> cancelLicense(String companyId);

  /// Genera una contraseña temporal (debe cambiarse al ingresar) y la devuelve.
  Future<String> resetUserPassword(String companyId, String userId);

  Future<void> setUserActive(
    String companyId,
    String userId, {
    required bool active,
  });

  /// Notifica a los administradores del comercio que reconecten el correo.
  Future<void> requestBankReconnect(String companyId);
}
