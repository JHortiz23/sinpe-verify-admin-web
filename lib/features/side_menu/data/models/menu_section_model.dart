import 'package:sinpe_verify_admin_web/features/side_menu/domain/entities/menu_section_entity.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/domain/value_objects/menu_code.dart';

/// Sección del menú tal como vendrá de la base.
class MenuSectionModel {
  final String? code;
  final List<MenuItemModel> items;

  const MenuSectionModel({this.code, required this.items});

  factory MenuSectionModel.fromJson(Map<String, dynamic> json) => MenuSectionModel(
        code: json['code'] as String?,
        items: (json['items'] as List<dynamic>)
            .map((e) => MenuItemModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  MenuSectionEntity toEntity(List<MenuItemModel> visibleItems) => MenuSectionEntity(
        code: code == null ? null : MenuCode(code!),
        items: visibleItems.map((e) => e.toEntity()).toList(),
      );
}

/// Opción del menú tal como vendrá de la base.
class MenuItemModel {
  final String code;
  final String path;
  final int? badgeCount;
  final String? tag;
  final bool bottomNav;

  /// Permiso de empleado requerido (`perm_history`, `perm_reports`,
  /// `perm_customers`). Nulo = visible para todos los roles del panel.
  final String? requiredPermission;

  const MenuItemModel({
    required this.code,
    required this.path,
    this.badgeCount,
    this.tag,
    this.bottomNav = false,
    this.requiredPermission,
  });

  factory MenuItemModel.fromJson(Map<String, dynamic> json) => MenuItemModel(
        code: json['code'] as String,
        path: json['path'] as String,
        badgeCount: json['badge_count'] as int?,
        tag: json['tag'] as String?,
        bottomNav: json['bottom_nav'] as bool? ?? false,
        requiredPermission: json['required_permission'] as String?,
      );

  MenuItemEntity toEntity() => MenuItemEntity(
        code: MenuCode(code),
        path: path,
        badgeCount: badgeCount,
        tag: tag == null ? null : MenuCode(tag!),
        showInBottomNav: bottomNav,
      );
}
