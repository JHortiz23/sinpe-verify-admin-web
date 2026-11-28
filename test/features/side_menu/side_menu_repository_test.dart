import 'package:flutter_test/flutter_test.dart';
import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/data/datasources/side_menu_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/data/repositories/side_menu_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/domain/entities/menu_section_entity.dart';

AppUser _user(UserRole role, {UserPermissions permissions = UserPermissions.all}) =>
    AppUser(id: 'u', username: 'u', fullName: 'Test User', role: role, permissions: permissions);

void main() {
  const repository = SideMenuRepositoryImpl(SideMenuMockDataSource());

  Future<List<String>> codesFor(AppUser user) async =>
      (await repository.getMenu(user)).allItems.map((i) => i.code.value).toList();

  test('Super Admin recibe el menú de plataforma', () async {
    expect(await codesFor(_user(UserRole.superAdmin)), [
      'admin_dashboard',
      'company_list',
      'company_create',
      'platform_users',
      'licenses',
      'platform_activity',
      'platform_settings',
    ]);
  });

  test('Administrador ve marketing y empleados', () async {
    final codes = await codesFor(_user(UserRole.admin));
    expect(codes, containsAll(['campaigns', 'employees', 'history', 'reports']));
    expect(codes, isNot(contains('company_list')));
  });

  test('Empleado no ve marketing ni empleados', () async {
    final codes = await codesFor(_user(UserRole.employee));
    expect(codes, isNot(contains('campaigns')));
    expect(codes, isNot(contains('employees')));
    expect(codes, containsAll(['dashboard', 'sinpe_verification', 'settings']));
  });

  test('Un permiso apagado oculta su opción y la sección vacía', () async {
    final menu = await repository.getMenu(
      _user(
        UserRole.employee,
        permissions: const UserPermissions(history: false, customers: false),
      ),
    );
    final codes = menu.allItems.map((i) => i.code.value);
    expect(codes, isNot(contains('history')));
    expect(codes, isNot(contains('customer_directory')));
    expect(menu.map((s) => s.code?.value), isNot(contains('customers')));
  });

  test('activeItemFor elige la ruta más específica', () async {
    final menu = await repository.getMenu(_user(UserRole.superAdmin));
    expect(menu.activeItemFor('/admin/companies/new')?.code.value, 'company_create');
    expect(menu.activeItemFor('/admin/companies')?.code.value, 'company_list');
    expect(menu.activeItemFor('/admin/companies/123')?.code.value, 'company_list');
    expect(menu.activeItemFor('/otra'), isNull);
  });
}
