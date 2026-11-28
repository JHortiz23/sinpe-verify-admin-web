import 'package:flutter_test/flutter_test.dart';
import 'package:sinpe_verify_admin_web/application/routes/route_names.dart';
import 'package:sinpe_verify_admin_web/application/routes/routes.dart';
import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';

AppUser _user(UserRole role, {UserPermissions permissions = UserPermissions.all}) =>
    AppUser(id: 'u', username: 'u', fullName: 'Test', role: role, permissions: permissions);

void main() {
  test('cada rol tiene su inicio', () {
    expect(AppRouter.homeFor(UserRole.superAdmin), RoutePaths.adminDashboard);
    expect(AppRouter.homeFor(UserRole.admin), RoutePaths.dashboard);
    expect(AppRouter.homeFor(UserRole.employee), RoutePaths.dashboard);
  });

  test('Super Admin solo entra al panel administrativo', () {
    final user = _user(UserRole.superAdmin);
    expect(AppRouter.canAccess(user, RoutePaths.adminLicenses), isTrue);
    expect(AppRouter.canAccess(user, RoutePaths.dashboard), isFalse);
  });

  test('el comercio no entra al panel administrativo', () {
    expect(AppRouter.canAccess(_user(UserRole.admin), RoutePaths.adminDashboard), isFalse);
    expect(AppRouter.canAccess(_user(UserRole.admin), RoutePaths.employees), isTrue);
  });

  test('Empleado: sin empleados ni campañas, y respeta sus permisos', () {
    final employee = _user(UserRole.employee);
    expect(AppRouter.canAccess(employee, RoutePaths.employees), isFalse);
    expect(AppRouter.canAccess(employee, RoutePaths.campaigns), isFalse);
    expect(AppRouter.canAccess(employee, RoutePaths.history), isTrue);

    final restricted = _user(
      UserRole.employee,
      permissions: const UserPermissions(history: false, reports: false),
    );
    expect(AppRouter.canAccess(restricted, RoutePaths.history), isFalse);
    expect(AppRouter.canAccess(restricted, RoutePaths.reports), isFalse);
    expect(AppRouter.canAccess(restricted, RoutePaths.customers), isTrue);
  });
}
