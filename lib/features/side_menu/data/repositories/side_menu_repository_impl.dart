import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/data/datasources/side_menu_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/data/models/menu_section_model.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/domain/entities/menu_section_entity.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/domain/errors/side_menu_failure.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/domain/repositories/side_menu_repository.dart';

class SideMenuRepositoryImpl implements SideMenuRepository {
  final SideMenuDataSource _dataSource;

  const SideMenuRepositoryImpl(this._dataSource);

  static String _roleToDb(UserRole role) => switch (role) {
    UserRole.superAdmin => 'super_admin',
    UserRole.admin => 'admin',
    UserRole.employee => 'employee',
  };

  /// Un permiso apagado oculta su opción del menú (solo aplica a Empleado).
  static bool _hasPermission(AppUser user, String? permission) {
    if (permission == null || user.role != UserRole.employee) return true;
    final p = user.permissions;
    return switch (permission) {
      'perm_history' => p.history,
      'perm_reports' => p.reports,
      'perm_customers' => p.customers,
      'perm_notes' => p.notes,
      _ => false,
    };
  }

  @override
  Future<List<MenuSectionEntity>> getMenu(AppUser user) async {
    final List<MenuSectionModel> sections;
    try {
      sections = await _dataSource.getMenuForRole(_roleToDb(user.role));
    } catch (_) {
      throw const SideMenuLoadFailure();
    }

    return [
      for (final section in sections)
        if (section.items.any(
          (i) => _hasPermission(user, i.requiredPermission),
        ))
          section.toEntity(
            section.items
                .where((i) => _hasPermission(user, i.requiredPermission))
                .toList(),
          ),
    ];
  }
}
