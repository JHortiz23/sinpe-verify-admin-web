import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/core/session/app_session.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/audit_action.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/company_detail_tab.dart';
import 'package:sinpe_verify_admin_web/features/features.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/presentation/widgets/platform_users_role_tab.dart';

import 'route_names.dart';

/// Configuración central de navegación (go_router).
///
/// Para agregar una pantalla:
/// 1. Registrar su nombre y path en [RouteNames] / [RoutePaths].
/// 2. Agregar su [GoRoute] en [AppRouter.routes] (dentro del [ShellRoute] si
///    lleva menú lateral).
/// 3. Si es exclusiva de un rol o permiso, agregarla en [AppRouter.canAccess].
/// 4. Navegar con `context.goNamed(RouteNames.x)`; nunca con paths escritos a mano.
class AppRouter {
  AppRouter._();

  static final GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'rootNavigator');

  static final GoRouter router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: RoutePaths.login,
    refreshListenable: AppSession.instance,
    redirect: _redirect,
    routes: routes,
    // Rutas desconocidas: el redirect decide (login o inicio del rol).
    onException: (_, _, router) => router.go(RoutePaths.login),
  );

  /// Pantalla de inicio de cada rol.
  static String homeFor(UserRole role) =>
      role.isPlatform ? RoutePaths.adminDashboard : RoutePaths.dashboard;

  /// Reglas de acceso:
  /// - Sin sesión → login.
  /// - Con sesión en login → inicio de su rol.
  /// - Ruta de otro panel o sin permiso → inicio de su rol.
  /// TODO: cambio obligatorio de contraseña (`mustChangePassword`) cuando
  /// exista esa pantalla.
  static String? _redirect(BuildContext context, GoRouterState state) {
    final user = AppSession.instance.user;
    final path = state.matchedLocation;
    final atLogin = path == RoutePaths.login;

    if (user == null) return atLogin ? null : RoutePaths.login;
    if (atLogin || path == '/') return homeFor(user.role);
    if (!canAccess(user, path)) return homeFor(user.role);
    return null;
  }

  /// Si el usuario puede abrir un path. Bloquea en la navegación lo mismo que
  /// el menú oculta (SPEC: un permiso apagado oculta la sección y bloquea su acceso).
  static bool canAccess(AppUser user, String path) {
    final isAdminPath =
        path == RoutePaths.adminRoot ||
        path.startsWith('${RoutePaths.adminRoot}/');
    if (user.role.isPlatform != isAdminPath) return false;
    if (user.role != UserRole.employee) return true;

    final p = user.permissions;
    return switch (path) {
      RoutePaths.employees || RoutePaths.campaigns => false,
      RoutePaths.history => p.history,
      RoutePaths.customers => p.customers,
      RoutePaths.reports => p.reports,
      _ => true,
    };
  }

  /// Ruta de un módulo que todavía no tiene pantalla: muestra un contenido
  /// temporal dentro del menú. Reemplazar `builder` al crear el módulo.
  static GoRoute _module(String name, String path, String menuCode) => GoRoute(
    name: name,
    path: path,
    pageBuilder: (_, state) => NoTransitionPage(
      key: state.pageKey,
      child: SideMenuModulePlaceholder(code: menuCode),
    ),
  );

  static final List<RouteBase> routes = [
    GoRoute(path: '/', redirect: (_, _) => RoutePaths.login),
    GoRoute(
      name: RouteNames.login,
      path: RoutePaths.login,
      builder: (_, _) => const LoginPage(),
    ),
    ShellRoute(
      builder: (_, state, child) =>
          SideMenuShellPage(currentPath: state.matchedLocation, child: child),
      routes: [
        // Panel del comercio
        _module(RouteNames.dashboard, RoutePaths.dashboard, 'dashboard'),
        _module(
          RouteNames.sinpeVerification,
          RoutePaths.sinpeVerification,
          'sinpe_verification',
        ),
        _module(RouteNames.history, RoutePaths.history, 'history'),
        _module(
          RouteNames.customers,
          RoutePaths.customers,
          'customer_directory',
        ),
        _module(RouteNames.campaigns, RoutePaths.campaigns, 'campaigns'),
        _module(RouteNames.employees, RoutePaths.employees, 'employees'),
        _module(RouteNames.reports, RoutePaths.reports, 'reports'),
        _module(RouteNames.settings, RoutePaths.settings, 'settings'),
        // Panel administrativo
        GoRoute(
          name: RouteNames.adminDashboard,
          path: RoutePaths.adminDashboard,
          pageBuilder: (_, state) => NoTransitionPage(
            key: state.pageKey,
            child: const AdminDashboardPage(),
          ),
        ),
        GoRoute(
          name: RouteNames.adminCompanies,
          path: RoutePaths.adminCompanies,
          // pageKey no incluye los query params: al filtrar se actualiza la
          // misma página en lugar de crear otra.
          pageBuilder: (_, state) => NoTransitionPage(
            key: state.pageKey,
            child: CompaniesPage(
              status: CompanyStatus.fromDb(
                state.uri.queryParameters[RoutePaths.statusQuery],
              ),
              query: state.uri.queryParameters[RoutePaths.searchQuery] ?? '',
            ),
          ),
        ),
        GoRoute(
          name: RouteNames.adminCompanyCreate,
          path: RoutePaths.adminCompanyCreate,
          pageBuilder: (_, state) => NoTransitionPage(
            key: state.pageKey,
            child: const CompanyCreatePage(),
          ),
        ),
        // Va después de "new" para que /admin/companies/new no se tome como un ID.
        // Query `tab`: pestaña inicial del detalle (ej. `license`, `bank_connections`).
        GoRoute(
          name: RouteNames.adminCompanyDetail,
          path: RoutePaths.adminCompanyDetail,
          pageBuilder: (_, state) => NoTransitionPage(
            key: state.pageKey,
            child: CompanyDetailPage(
              companyId: state.pathParameters[RoutePaths.companyIdParam]!,
              tab: CompanyDetailTab.fromQuery(
                state.uri.queryParameters[RoutePaths.tabQuery],
              ),
            ),
          ),
        ),
        GoRoute(
          name: RouteNames.adminUsers,
          path: RoutePaths.adminUsers,
          pageBuilder: (_, state) => NoTransitionPage(
            key: state.pageKey,
            child: PlatformUsersPage(
              tab: PlatformUsersRoleTab.fromQuery(
                state.uri.queryParameters[RoutePaths.roleQuery],
              ),
              query: state.uri.queryParameters[RoutePaths.searchQuery] ?? '',
            ),
          ),
        ),
        GoRoute(
          name: RouteNames.adminLicenses,
          path: RoutePaths.adminLicenses,
          pageBuilder: (_, state) =>
              NoTransitionPage(key: state.pageKey, child: const LicensesPage()),
        ),
        GoRoute(
          name: RouteNames.adminActivity,
          path: RoutePaths.adminActivity,
          pageBuilder: (_, state) {
            final action = state.uri.queryParameters[RoutePaths.actionQuery];
            return NoTransitionPage(
              key: state.pageKey,
              child: PlatformActivityPage(
                // Un valor inválido en la URL = todas las acciones.
                action: action != null && AuditAction.isValid(action)
                    ? AuditAction(action)
                    : null,
              ),
            );
          },
        ),
        GoRoute(
          name: RouteNames.adminSettings,
          path: RoutePaths.adminSettings,
          pageBuilder: (_, state) => NoTransitionPage(
            key: state.pageKey,
            child: const PlatformSettingsPage(),
          ),
        ),
      ],
    ),
  ];
}
