import 'package:sinpe_verify_admin_web/features/side_menu/data/models/menu_section_model.dart';

abstract interface class SideMenuDataSource {
  /// Menú configurado para un rol (`super_admin`, `admin`, `employee`).
  Future<List<MenuSectionModel>> getMenuForRole(String role);
}

/// Menús de prueba por rol, tomados del prototipo. Se reemplazará por un
/// datasource remoto que lea la configuración de la base.
class SideMenuMockDataSource implements SideMenuDataSource {
  const SideMenuMockDataSource();

  static const List<Map<String, dynamic>> _commerceMenu = [
    {
      'code': null,
      'items': [
        {'code': 'dashboard', 'path': '/dashboard', 'bottom_nav': true},
      ],
    },
    {
      'code': 'operations',
      'items': [
        {
          'code': 'sinpe_verification',
          'path': '/sinpe-verification',
          'badge_count': 4,
          'bottom_nav': true,
        },
        {
          'code': 'history',
          'path': '/history',
          'bottom_nav': true,
          'required_permission': 'perm_history',
        },
      ],
    },
    {
      'code': 'customers',
      'items': [
        {
          'code': 'customer_directory',
          'path': '/customers',
          'bottom_nav': true,
          'required_permission': 'perm_customers',
        },
      ],
    },
    {
      'code': 'marketing',
      'roles': ['admin'],
      'items': [
        {'code': 'campaigns', 'path': '/campaigns', 'tag': 'phase_2'},
      ],
    },
    {
      'code': 'management',
      'items': [
        {
          'code': 'employees',
          'path': '/employees',
          'roles': ['admin'],
        },
        {
          'code': 'reports',
          'path': '/reports',
          'required_permission': 'perm_reports',
        },
        {'code': 'settings', 'path': '/settings'},
      ],
    },
  ];

  static const List<Map<String, dynamic>> _platformMenu = [
    {
      'code': null,
      'items': [
        {
          'code': 'admin_dashboard',
          'path': '/admin/dashboard',
          'bottom_nav': true,
        },
      ],
    },
    {
      'code': 'companies',
      'items': [
        {
          'code': 'company_list',
          'path': '/admin/companies',
          'bottom_nav': true,
        },
        {'code': 'company_create', 'path': '/admin/companies/new'},
      ],
    },
    {
      'code': 'users',
      'items': [
        {
          'code': 'platform_users',
          'path': '/admin/users',
          'bottom_nav': true,
        },
      ],
    },
    {
      'code': 'platform',
      'items': [
        {
          'code': 'licenses',
          'path': '/admin/licenses',
          'badge_count': 2,
          'bottom_nav': true,
        },
        {
          'code': 'platform_activity',
          'path': '/admin/activity',
        },
        {'code': 'platform_settings', 'path': '/admin/settings'},
      ],
    },
  ];

  @override
  Future<List<MenuSectionModel>> getMenuForRole(String role) async {
    // Simula la latencia de red.
    await Future<void>.delayed(const Duration(milliseconds: 250));

    final source = role == 'super_admin' ? _platformMenu : _commerceMenu;

    // Filtra secciones e ítems restringidos a ciertos roles (`roles`).
    bool allowed(Map<String, dynamic> json) {
      final roles = json['roles'] as List<dynamic>?;
      return roles == null || roles.contains(role);
    }

    return source.where(allowed).map((section) {
      final items = (section['items'] as List<dynamic>)
          .cast<Map<String, dynamic>>()
          .where(allowed)
          .toList();
      return MenuSectionModel.fromJson({...section, 'items': items});
    }).toList();
  }
}
