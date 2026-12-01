import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';

/// Opción de [AppOverflowMenuButton].
class AppOverflowMenuItem {
  const AppOverflowMenuItem({
    required this.label,
    required this.onPressed,
    this.icon,
    this.destructive = false,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;

  /// Texto rojo (la acción igual debe pedir confirmación).
  final bool destructive;
}

/// Botón "⋯" que abre un menú con acciones secundarias. Se usa cuando no
/// caben todos los botones (ej. filas de tabla en pantallas medianas).
class AppOverflowMenuButton extends StatelessWidget {
  const AppOverflowMenuButton({
    super.key,
    required this.items,
    required this.tooltip,
  });

  final List<AppOverflowMenuItem> items;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    return MenuAnchor(
      alignmentOffset: const Offset(0, 6),
      style: MenuStyle(
        alignment: AlignmentDirectional.bottomEnd,
        backgroundColor: const WidgetStatePropertyAll(AppTheme.surface),
        surfaceTintColor: const WidgetStatePropertyAll(AppTheme.surface),
        shadowColor: const WidgetStatePropertyAll(AppTheme.overlayShadow),
        elevation: const WidgetStatePropertyAll(8),
        padding: const WidgetStatePropertyAll(EdgeInsets.all(6)),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTheme.radiusLg),
            side: const BorderSide(color: AppTheme.border),
          ),
        ),
      ),
      menuChildren: [
        for (final item in items)
          MenuItemButton(
            onPressed: item.onPressed,
            leadingIcon: item.icon == null ? null : Icon(item.icon, size: 16),
            style: ButtonStyle(
              minimumSize: const WidgetStatePropertyAll(Size(200, 40)),
              padding: const WidgetStatePropertyAll(
                EdgeInsets.symmetric(horizontal: 10),
              ),
              foregroundColor: WidgetStatePropertyAll(
                item.destructive ? AppTheme.alertFg : AppTheme.text,
              ),
              iconColor: WidgetStatePropertyAll(
                item.destructive ? AppTheme.alertFg : AppTheme.menuText,
              ),
              backgroundColor: const WidgetStatePropertyAll(AppTheme.surface),
              overlayColor: WidgetStatePropertyAll(
                item.destructive ? AppTheme.dangerSurface : AppTheme.menuHover,
              ),
              textStyle: WidgetStatePropertyAll(
                AppText.body2.copyWith(fontWeight: FontWeight.w500),
              ),
              shape: WidgetStatePropertyAll(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                ),
              ),
            ),
            child: Text(item.label),
          ),
      ],
      builder: (context, controller, _) => SizedBox(
        width: 36,
        height: 36,
        child: IconButton(
          tooltip: tooltip,
          onPressed: () =>
              controller.isOpen ? controller.close() : controller.open(),
          icon: const Icon(LucideIcons.ellipsis, size: 18),
          color: AppTheme.menuText,
          padding: EdgeInsets.zero,
          style: IconButton.styleFrom(
            backgroundColor: AppTheme.surface,
            hoverColor: AppTheme.menuHover,
            highlightColor: AppTheme.border,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppTheme.radiusSm),
              side: const BorderSide(color: AppTheme.borderStrong),
            ),
          ),
        ),
      ),
    );
  }
}
