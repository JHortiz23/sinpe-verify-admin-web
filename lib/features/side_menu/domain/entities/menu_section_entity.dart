import 'package:sinpe_verify_admin_web/features/side_menu/domain/value_objects/menu_code.dart';

/// Grupo del menú lateral (ej. "OPERACIONES"). Sin título = va arriba, sin encabezado.
class MenuSectionEntity {
  /// Código de la sección (`operations`, `customers`…). La UI lo traduce.
  final MenuCode? code;
  final List<MenuItemEntity> items;

  const MenuSectionEntity({this.code, required this.items});
}

extension MenuSectionsX on List<MenuSectionEntity> {
  List<MenuItemEntity> get allItems => [for (final s in this) ...s.items];

  /// Opción activa para un path: la de path más largo que coincida
  /// (así `/admin/companies/new` activa "Crear compañía" y no "Listado").
  MenuItemEntity? activeItemFor(String path) {
    MenuItemEntity? best;
    for (final item in allItems) {
      final matches = path == item.path || path.startsWith('${item.path}/');
      if (matches && (best == null || item.path.length > best.path.length)) {
        best = item;
      }
    }
    return best;
  }
}

/// Opción del menú lateral.
class MenuItemEntity {
  /// Código del módulo (`dashboard`, `sinpe_verification`…). La UI lo traduce
  /// y le asigna su ícono.
  final MenuCode code;

  /// Path de la ruta a la que navega (ej. `/sinpe-verification`).
  final String path;

  /// Contador opcional (ej. pagos pendientes, licencias por vencer).
  final int? badgeCount;

  /// Etiqueta opcional junto al texto (ej. `phase_2` → "Fase 2").
  final MenuCode? tag;

  /// Si aparece en la barra inferior en móvil; las demás van en "Más".
  final bool showInBottomNav;

  const MenuItemEntity({
    required this.code,
    required this.path,
    this.badgeCount,
    this.tag,
    this.showInBottomNav = false,
  });
}
