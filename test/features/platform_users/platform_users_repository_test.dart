import 'package:flutter_test/flutter_test.dart';
import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/core/mock/platform_mock_db.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/audit_action.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/email_address.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/username.dart';
import 'package:sinpe_verify_admin_web/features/companies/data/datasources/companies_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/companies/data/repositories/companies_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/data/datasources/platform_users_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/data/repositories/platform_users_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/entities/platform_user_entity.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/errors/platform_users_failure.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/presentation/widgets/platform_users_role_tab.dart';

PlatformUserDraft _draft({
  String name = 'Rosa Quirós',
  String username = 'rosa',
  String companyId = 'co-01',
  UserRole role = UserRole.employee,
}) => PlatformUserDraft(
  fullName: name,
  email: EmailAddress('rosa@comercio.cr'),
  username: Username(username),
  companyId: companyId,
  role: role,
);

void main() {
  final now = DateTime.utc(2026, 12, 8, 16, 0);
  final users = PlatformUsersRepositoryImpl(
    PlatformUsersMockDataSource(now: () => now),
  );
  final companies = CompaniesRepositoryImpl(
    CompaniesMockDataSource(now: () => now),
  );

  setUp(PlatformMockDb.reset);

  test('lista por rol con contadores de toda la plataforma', () async {
    final admins = await users.getUsers(role: UserRole.admin);
    expect(admins.items, hasLength(6));
    expect(admins.adminsCount, 6);
    expect(admins.employeesCount, 5);
    expect(admins.items.every((u) => u.role == UserRole.admin), isTrue);

    final rocio = admins.items.firstWhere((u) => u.username == 'rocio');
    expect(rocio.companyName, 'Panadería La Esquina');
    expect(rocio.email, 'rocio@panaderialaesquina.cr');
  });

  test('busca por nombre, usuario, correo o compañía (sin tildes)', () async {
    final byCompany = await users.getUsers(
      role: UserRole.employee,
      query: 'cafe montana',
    );
    expect(byCompany.items.single.fullName, 'Felipe Mora');

    final byName = await users.getUsers(role: UserRole.admin, query: 'rocio');
    expect(byName.items.single.username, 'rocio');
  });

  test(
    'crear: contraseña temporal y aparece en el detalle de la compañía',
    () async {
      final password = await users.createUser(_draft());
      expect(password, matches(RegExp(r'^Sv\d{4}![a-z]$')));

      final detail = await companies.getCompanyDetail('co-01');
      final rosa = detail.users.firstWhere((u) => u.username == 'rosa');
      expect(rosa.mustChangePassword, isTrue);
      expect(detail.activity.first.action, AuditAction.userCreated);
    },
  );

  test('el usuario debe ser único en toda la plataforma', () {
    expect(
      users.createUser(_draft(username: 'andrea')),
      throwsA(isA<PlatformUsernameTakenFailure>()),
    );
    expect(
      users.createUser(_draft(username: 'superadmin')),
      throwsA(isA<PlatformUsernameTakenFailure>()),
    );
  });

  test('la licencia limita los usuarios activos', () async {
    // Salón Bella Vista: licencia Básica de 3 usuarios, tiene 1.
    await users.createUser(_draft(username: 'uno', companyId: 'co-06'));
    await users.createUser(_draft(username: 'dos', companyId: 'co-06'));
    expect(
      users.createUser(_draft(username: 'tres', companyId: 'co-06')),
      throwsA(
        isA<PlatformUserLimitReachedFailure>().having(
          (f) => f.maxUsers,
          'maxUsers',
          3,
        ),
      ),
    );
  });

  test('editar y reasignar de compañía', () async {
    final felipe = (await users.getUsers(
      role: UserRole.employee,
      query: 'felipe',
    )).items.single;

    await users.updateUser(
      felipe.id,
      _draft(name: 'Felipe Mora', username: 'felipe', companyId: 'co-01'),
    );

    final moved = (await users.getUsers(
      role: UserRole.employee,
      query: 'felipe',
    )).items.single;
    expect(moved.companyId, 'co-01');
    final cafe = await companies.getCompanyDetail('co-05');
    expect(cafe.users.any((u) => u.username == 'felipe'), isFalse);
  });

  test('desactivar, revocar sesiones y restablecer', () async {
    final diego = (await users.getUsers(
      role: UserRole.employee,
      query: 'diego',
    )).items.single;

    await users.setActive(diego.id, active: false);
    await users.revokeSessions(diego.id);
    await users.resetPassword(diego.id);

    final after = (await users.getUsers(
      role: UserRole.employee,
      query: 'diego',
    )).items.single;
    expect(after.isActive, isFalse);
    expect(after.mustChangePassword, isTrue);

    final detail = await companies.getCompanyDetail('co-01');
    expect(
      detail.activity.map((a) => a.action),
      containsAll([
        AuditAction.userDeactivated,
        AuditAction.sessionsRevoked,
        AuditAction.passwordReset,
      ]),
    );
  });

  test('un usuario inexistente da PlatformUserNotFoundFailure', () {
    expect(
      users.revokeSessions('nadie'),
      throwsA(isA<PlatformUserNotFoundFailure>()),
    );
  });

  test('la pestaña se lee de la URL; si no existe, Administradores', () {
    expect(
      PlatformUsersRoleTab.fromQuery('employee'),
      PlatformUsersRoleTab.employees,
    );
    expect(PlatformUsersRoleTab.fromQuery(null), PlatformUsersRoleTab.admins);
  });

  test('usuario sugerido desde el nombre', () {
    expect(Username.suggestFrom('Ángela Mora'), 'angela');
  });
}
