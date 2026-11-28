import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:sinpe_verify_admin_web/features/features.dart';

import 'route_names.dart';

/// Configuración central de navegación (go_router).
///
/// Para agregar una pantalla:
/// 1. Registrar su nombre y path en [RouteNames] / [RoutePaths].
/// 2. Agregar su [GoRoute] en [AppRouter.routes].
/// 3. Navegar con `context.goNamed(RouteNames.x)`; nunca con paths escritos a mano.
class AppRouter {
  AppRouter._();

  static final GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'rootNavigator');

  static final GoRouter router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: RoutePaths.login,
    routes: routes,
    // Rutas desconocidas vuelven al ingreso.
    // TODO: cuando exista sesión, enviar al inicio del rol en lugar del login.
    onException: (_, _, router) => router.go(RoutePaths.login),
    // TODO: agregar `redirect` con las reglas de acceso del SPEC
    // (sesión, cambio obligatorio de contraseña y rutas por rol)
    // cuando exista la capa de autenticación.
  );

  static final List<RouteBase> routes = [
    GoRoute(
      path: '/',
      redirect: (_, _) => RoutePaths.login,
    ),
    GoRoute(
      name: RouteNames.login,
      path: RoutePaths.login,
      builder: (_, _) => const LoginPage(),
    ),
  ];
}
