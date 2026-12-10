import 'package:sinpe_verify_admin_web/features/admin_dashboard/data/datasources/admin_dashboard_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/data/repositories/admin_dashboard_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/use_cases/get_admin_dashboard_use_case.dart';
import 'package:sinpe_verify_admin_web/features/companies/data/datasources/companies_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/companies/data/repositories/companies_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/use_cases/change_company_status_use_case.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/use_cases/create_company_use_case.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/use_cases/get_companies_use_case.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/use_cases/revoke_company_access_use_case.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/use_cases/get_company_detail_use_case.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/use_cases/update_company_license_use_case.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/use_cases/renew_company_license_use_case.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/use_cases/cancel_company_license_use_case.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/use_cases/reset_company_user_password_use_case.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/use_cases/set_company_user_active_use_case.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/use_cases/request_bank_reconnect_use_case.dart';
import 'package:sinpe_verify_admin_web/features/licenses/data/datasources/licenses_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/licenses/data/repositories/licenses_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/licenses/domain/use_cases/get_licenses_use_case.dart';
import 'package:sinpe_verify_admin_web/features/licenses/domain/use_cases/renew_license_use_case.dart';
import 'package:sinpe_verify_admin_web/features/login/data/datasources/login_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/login/data/repositories/login_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/login/domain/use_cases/login_use_case.dart';
import 'package:sinpe_verify_admin_web/features/platform_activity/data/datasources/platform_activity_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/platform_activity/data/repositories/platform_activity_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/platform_activity/domain/use_cases/get_platform_activity_use_case.dart';
import 'package:sinpe_verify_admin_web/features/platform_settings/data/datasources/platform_settings_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/platform_settings/data/repositories/platform_settings_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/platform_settings/domain/use_cases/get_platform_settings_use_case.dart';
import 'package:sinpe_verify_admin_web/features/platform_settings/domain/use_cases/save_platform_settings_use_case.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/data/datasources/platform_users_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/data/repositories/platform_users_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/use_cases/get_platform_users_use_case.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/use_cases/get_company_options_use_case.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/use_cases/create_platform_user_use_case.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/use_cases/update_platform_user_use_case.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/use_cases/reset_platform_user_password_use_case.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/use_cases/set_platform_user_active_use_case.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/use_cases/revoke_platform_user_sessions_use_case.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/data/datasources/side_menu_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/data/repositories/side_menu_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/domain/use_cases/get_side_menu_use_case.dart';

/// Punto único donde se arman las dependencias (datasource → repositorio →
/// caso de uso).
///
/// Por ahora usa datasources de prueba. Al conectar el backend, solo se
/// cambia aquí el datasource mock por el remoto; las pantallas no cambian.
/// Se reemplazará por la inyección de la librería de estado que se elija.
abstract final class Injector {
  // ** Login ** //
  static const LoginUseCase loginUseCase = LoginUseCase(
    LoginRepositoryImpl(LoginMockDataSource()),
  );

  // ** Menú lateral ** //
  static const GetSideMenuUseCase getSideMenuUseCase = GetSideMenuUseCase(
    SideMenuRepositoryImpl(SideMenuMockDataSource()),
  );

  // ** Dashboard del Super Admin ** //
  static const GetAdminDashboardUseCase getAdminDashboardUseCase =
      GetAdminDashboardUseCase(
        AdminDashboardRepositoryImpl(AdminDashboardMockDataSource()),
      );

  // ** Compañías ** //
  static const CompaniesRepositoryImpl _companiesRepository =
      CompaniesRepositoryImpl(CompaniesMockDataSource());
  static const GetCompaniesUseCase getCompaniesUseCase = GetCompaniesUseCase(
    _companiesRepository,
  );
  static const ChangeCompanyStatusUseCase changeCompanyStatusUseCase =
      ChangeCompanyStatusUseCase(_companiesRepository);
  static const RevokeCompanyAccessUseCase revokeCompanyAccessUseCase =
      RevokeCompanyAccessUseCase(_companiesRepository);
  static const CreateCompanyUseCase createCompanyUseCase = CreateCompanyUseCase(
    _companiesRepository,
  );

  // Detalle de compañía
  static const GetCompanyDetailUseCase getCompanyDetailUseCase =
      GetCompanyDetailUseCase(_companiesRepository);
  static const UpdateCompanyLicenseUseCase updateCompanyLicenseUseCase =
      UpdateCompanyLicenseUseCase(_companiesRepository);
  static const RenewCompanyLicenseUseCase renewCompanyLicenseUseCase =
      RenewCompanyLicenseUseCase(_companiesRepository);
  static const CancelCompanyLicenseUseCase cancelCompanyLicenseUseCase =
      CancelCompanyLicenseUseCase(_companiesRepository);
  static const ResetCompanyUserPasswordUseCase resetCompanyUserPasswordUseCase =
      ResetCompanyUserPasswordUseCase(_companiesRepository);
  static const SetCompanyUserActiveUseCase setCompanyUserActiveUseCase =
      SetCompanyUserActiveUseCase(_companiesRepository);
  static const RequestBankReconnectUseCase requestBankReconnectUseCase =
      RequestBankReconnectUseCase(_companiesRepository);

  // ** Administradores y empleados ** //
  static const PlatformUsersRepositoryImpl _platformUsersRepository =
      PlatformUsersRepositoryImpl(PlatformUsersMockDataSource());
  static const GetPlatformUsersUseCase getPlatformUsersUseCase =
      GetPlatformUsersUseCase(_platformUsersRepository);
  static const GetCompanyOptionsUseCase getCompanyOptionsUseCase =
      GetCompanyOptionsUseCase(_platformUsersRepository);
  static const CreatePlatformUserUseCase createPlatformUserUseCase =
      CreatePlatformUserUseCase(_platformUsersRepository);
  static const UpdatePlatformUserUseCase updatePlatformUserUseCase =
      UpdatePlatformUserUseCase(_platformUsersRepository);
  static const ResetPlatformUserPasswordUseCase
  resetPlatformUserPasswordUseCase = ResetPlatformUserPasswordUseCase(
    _platformUsersRepository,
  );
  static const SetPlatformUserActiveUseCase setPlatformUserActiveUseCase =
      SetPlatformUserActiveUseCase(_platformUsersRepository);
  static const RevokePlatformUserSessionsUseCase
  revokePlatformUserSessionsUseCase = RevokePlatformUserSessionsUseCase(
    _platformUsersRepository,
  );

  // ** Licencias ** //
  static const LicensesRepositoryImpl _licensesRepository =
      LicensesRepositoryImpl(LicensesMockDataSource());
  static const GetLicensesUseCase getLicensesUseCase = GetLicensesUseCase(
    _licensesRepository,
  );
  static const RenewLicenseUseCase renewLicenseUseCase = RenewLicenseUseCase(
    _licensesRepository,
  );

  // ** Actividad (auditoría de plataforma) ** //
  static const GetPlatformActivityUseCase getPlatformActivityUseCase =
      GetPlatformActivityUseCase(
        PlatformActivityRepositoryImpl(PlatformActivityMockDataSource()),
      );

  // ** Configuración de la plataforma ** //
  static const PlatformSettingsRepositoryImpl _platformSettingsRepository =
      PlatformSettingsRepositoryImpl(PlatformSettingsMockDataSource());
  static const GetPlatformSettingsUseCase getPlatformSettingsUseCase =
      GetPlatformSettingsUseCase(_platformSettingsRepository);
  static const SavePlatformSettingsUseCase savePlatformSettingsUseCase =
      SavePlatformSettingsUseCase(_platformSettingsRepository);
}
