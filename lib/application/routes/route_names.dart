/// Nombres de las rutas, para navegar con `context.goNamed(RouteNames.x)`.
class RouteNames {
  const RouteNames._();

  // ** Acceso ** //
  static const login = 'login';

  // ** Panel del comercio ** //
  static const dashboard = 'dashboard';
  static const sinpeVerification = 'sinpeVerification';
  static const history = 'history';
  static const customers = 'customers';
  static const campaigns = 'campaigns';
  static const employees = 'employees';
  static const reports = 'reports';
  static const settings = 'settings';

  // ** Panel administrativo (Super Admin) ** //
  static const adminDashboard = 'adminDashboard';
  static const adminCompanies = 'adminCompanies';
  static const adminCompanyCreate = 'adminCompanyCreate';
  static const adminCompanyDetail = 'adminCompanyDetail';
  static const adminUsers = 'adminUsers';
  static const adminLicenses = 'adminLicenses';
  static const adminActivity = 'adminActivity';
  static const adminSettings = 'adminSettings';
}

/// Paths (URL) de las rutas. Deben coincidir con los `path` que devuelve el
/// menú (hoy `SideMenuMockDataSource`, mañana la base).
class RoutePaths {
  const RoutePaths._();

  // ** Acceso ** //
  static const login = '/login';

  // ** Panel del comercio ** //
  static const dashboard = '/dashboard';
  static const sinpeVerification = '/sinpe-verification';
  static const history = '/history';
  static const customers = '/customers';
  static const campaigns = '/campaigns';
  static const employees = '/employees';
  static const reports = '/reports';
  static const settings = '/settings';

  // ** Panel administrativo (Super Admin) ** //
  static const adminRoot = '/admin';

  // Parámetros y query params
  static const companyIdParam = 'companyId';
  static const tabQuery = 'tab';
  static const statusQuery = 'status';
  static const roleQuery = 'role';
  static const actionQuery = 'action';
  static const searchQuery = 'q';

  static const adminDashboard = '$adminRoot/dashboard';
  static const adminCompanies = '$adminRoot/companies';
  static const adminCompanyCreate = '$adminRoot/companies/new';
  static const adminCompanyDetail = '$adminRoot/companies/:$companyIdParam';
  static const adminUsers = '$adminRoot/users';
  static const adminLicenses = '$adminRoot/licenses';
  static const adminActivity = '$adminRoot/activity';
  static const adminSettings = '$adminRoot/settings';
}
