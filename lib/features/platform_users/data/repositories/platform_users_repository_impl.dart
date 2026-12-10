import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/data/datasources/platform_users_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/entities/platform_user_entity.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/errors/platform_users_failure.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/repositories/platform_users_repository.dart';

class PlatformUsersRepositoryImpl implements PlatformUsersRepository {
  final PlatformUsersDataSource _dataSource;

  const PlatformUsersRepositoryImpl(this._dataSource);

  static String _roleToDb(UserRole role) =>
      role == UserRole.admin ? 'admin' : 'employee';

  static Map<String, dynamic> _body(PlatformUserDraft d) => {
    'full_name': d.fullName.trim(),
    'email': d.email.value,
    'username': d.username.value,
    'role': _roleToDb(d.role),
    'company_id': d.companyId,
  };

  @override
  Future<PlatformUserListEntity> getUsers({
    required UserRole role,
    String query = '',
  }) async {
    try {
      final q = query.trim();
      final list = await _dataSource.getUsers(
        role: _roleToDb(role),
        query: q.isEmpty ? null : q,
      );
      return list.toEntity();
    } catch (_) {
      throw const PlatformUsersLoadFailure();
    }
  }

  @override
  Future<List<CompanyOptionEntity>> getCompanyOptions() async {
    try {
      final rows = await _dataSource.getCompanyOptions();
      return [
        for (final r in rows)
          CompanyOptionEntity(id: r['id'] as String, name: r['name'] as String),
      ];
    } catch (_) {
      throw const PlatformUsersLoadFailure();
    }
  }

  @override
  Future<String> createUser(PlatformUserDraft draft) =>
      _action(() => _dataSource.createUser(_body(draft)));

  @override
  Future<void> updateUser(String userId, PlatformUserDraft draft) =>
      _action(() => _dataSource.updateUser(userId, _body(draft)));

  @override
  Future<String> resetPassword(String userId) =>
      _action(() => _dataSource.resetPassword(userId));

  @override
  Future<void> setActive(String userId, {required bool active}) =>
      _action(() => _dataSource.setActive(userId, active));

  @override
  Future<void> revokeSessions(String userId) =>
      _action(() => _dataSource.revokeSessions(userId));

  Future<T> _action<T>(Future<T> Function() run) async {
    try {
      return await run();
    } on PlatformUsersConflictException catch (e) {
      throw switch (e.code) {
        'username_taken' => const PlatformUsernameTakenFailure(),
        'user_limit' => PlatformUserLimitReachedFailure(e.maxUsers ?? 0),
        _ => const PlatformUsersActionFailure(),
      };
    } on PlatformUsersNotFoundException {
      throw const PlatformUserNotFoundFailure();
    } catch (_) {
      throw const PlatformUsersActionFailure();
    }
  }
}
