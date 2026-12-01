import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_avatar.dart';

/// Acción del menú de perfil (ej. "Seguridad y contraseña", "Cerrar sesión").
class AppUserMenuAction {
  const AppUserMenuAction({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;
}

/// Botón de perfil de la barra superior: avatar + nombre y rol. Al tocarlo
/// abre un menú con el nombre, líneas de detalle y las [actions].
///
/// Con [compact] (móvil) solo muestra el avatar.
class AppUserMenuButton extends StatelessWidget {
  const AppUserMenuButton({
    super.key,
    required this.initials,
    required this.name,
    required this.subtitle,
    required this.semanticLabel,
    this.details = const [],
    this.actions = const [],
    this.avatarBackgroundColor = AppTheme.menuActiveBg,
    this.avatarForegroundColor = AppTheme.menuActiveText,
    this.compact = false,
  });

  static const double _menuWidth = 280;

  final String initials;
  final String name;

  /// Texto debajo del nombre en el botón (ej. el rol).
  final String subtitle;

  /// Nombre del botón para lectores de pantalla (ej. "Menú de perfil").
  final String semanticLabel;

  /// Líneas debajo del nombre dentro del menú (ej. "Super Admin · SINPE VERIFY").
  final List<String> details;

  final List<AppUserMenuAction> actions;
  final Color avatarBackgroundColor;
  final Color avatarForegroundColor;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return MenuAnchor(
      alignmentOffset: const Offset(0, 8),
      style: MenuStyle(
        alignment: AlignmentDirectional.bottomEnd,
        backgroundColor: const WidgetStatePropertyAll(AppTheme.surface),
        surfaceTintColor: const WidgetStatePropertyAll(AppTheme.surface),
        shadowColor: const WidgetStatePropertyAll(AppTheme.overlayShadow),
        elevation: const WidgetStatePropertyAll(8),
        padding: const WidgetStatePropertyAll(EdgeInsets.all(8)),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTheme.radiusLg),
            side: const BorderSide(color: AppTheme.border),
          ),
        ),
      ),
      menuChildren: [
        SizedBox(
          width: _menuWidth - 16,
          child: Container(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
            margin: const EdgeInsets.only(bottom: 4),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppTheme.border)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Text(
                  name,
                  style: AppText.body2.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppTheme.text,
                  ),
                ),
                for (final line in details)
                  Text(
                    line,
                    style: AppText.caption.copyWith(
                      color: AppTheme.menuSectionText,
                    ),
                  ),
              ],
            ),
          ),
        ),
        for (final action in actions)
          MenuItemButton(
            onPressed: action.onPressed,
            leadingIcon: Icon(action.icon, size: 18),
            style: ButtonStyle(
              fixedSize: const WidgetStatePropertyAll(
                Size(_menuWidth - 16, 40),
              ),
              padding: const WidgetStatePropertyAll(
                EdgeInsets.symmetric(horizontal: 10),
              ),
              foregroundColor: const WidgetStatePropertyAll(AppTheme.text),
              iconColor: const WidgetStatePropertyAll(AppTheme.menuText),
              backgroundColor: const WidgetStatePropertyAll(AppTheme.surface),
              overlayColor: WidgetStateProperty.resolveWith(
                (states) => states.contains(WidgetState.pressed)
                    ? AppTheme.border
                    : AppTheme.menuHover,
              ),
              textStyle: WidgetStatePropertyAll(AppText.body2),
              shape: WidgetStatePropertyAll(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                ),
              ),
            ),
            child: Text(action.label),
          ),
      ],
      builder: (context, controller, _) {
        return Semantics(
          button: true,
          label: semanticLabel,
          child: InkWell(
            onTap: () =>
                controller.isOpen ? controller.close() : controller.open(),
            borderRadius: BorderRadius.circular(AppTheme.radiusSm),
            hoverColor: AppTheme.menuHover,
            highlightColor: AppTheme.border,
            splashColor: AppTheme.menuHover,
            focusColor: AppTheme.menuHover,
            child: Container(
              height: 44,
              constraints: const BoxConstraints(minWidth: 44),
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppAvatar(
                    initials: initials,
                    size: 32,
                    backgroundColor: avatarBackgroundColor,
                    foregroundColor: avatarForegroundColor,
                  ),
                  if (!compact) ...[
                    const SizedBox(width: 10),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 200),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.body2.copyWith(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.text,
                              height: 1.2,
                            ),
                          ),
                          Text(
                            subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.caption.copyWith(
                              color: AppTheme.menuSectionText,
                              height: 1.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
