import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/domain/entities/menu_section_entity.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_labels.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_palette.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_count_badge.dart';

/// Opción del menú: ícono, texto y, opcionalmente, contador o etiqueta.
class SideMenuItemTile extends StatelessWidget {
  const SideMenuItemTile({
    super.key,
    required this.item,
    required this.palette,
    required this.isActive,
    required this.onTap,
    this.height = 40,
  });

  final MenuItemEntity item;
  final SideMenuPalette palette;
  final bool isActive;
  final VoidCallback onTap;
  final double height;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final color = isActive ? palette.itemActiveText : palette.itemText;
    final label = SideMenuLabels.item(l10n, item.code);

    return Semantics(
      selected: isActive,
      button: true,
      label: label,
      excludeSemantics: true,
      child: Material(
        // Mismo color con opacidad 0 cuando no está activo: si se usara
        // Colors.transparent (negro transparente), la animación de Material
        // pasaría por tonos oscuros al cambiar de estado.
        color: isActive
            ? palette.itemActiveBg
            : palette.itemActiveBg.withValues(alpha: 0),
        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
          // Activa: el hover es el mismo verde, así no cambia al pasar el mouse.
          // No usar Colors.transparent: Flutter web lo pinta negro opaco.
          hoverColor: isActive ? palette.itemActiveBg : palette.itemHover,
          highlightColor: palette.itemHover,
          splashColor: palette.itemActiveBg,
          focusColor: palette.itemHover,
          child: SizedBox(
            height: height,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  Icon(SideMenuLabels.icon(item.code), size: 18, color: color),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      label,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.body2.copyWith(
                        color: color,
                        fontWeight: isActive
                            ? FontWeight.w600
                            : FontWeight.w400,
                        height: 1.2,
                      ),
                    ),
                  ),
                  if (item.badgeCount != null && item.badgeCount! > 0) ...[
                    const SizedBox(width: 8),
                    AppCountBadge(
                      count: item.badgeCount!,
                      backgroundColor: palette.badgeBg,
                      foregroundColor: palette.badgeFg,
                    ),
                  ],
                  if (item.tag != null) ...[
                    const SizedBox(width: 8),
                    _Tag(
                      text: SideMenuLabels.tag(l10n, item.tag!),
                      palette: palette,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({required this.text, required this.palette});

  final String text;
  final SideMenuPalette palette;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: palette.tagBg,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        text,
        style: AppText.caption.copyWith(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: palette.tagFg,
        ),
      ),
    );
  }
}
