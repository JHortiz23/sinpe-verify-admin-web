import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';

/// Tarjeta seleccionable con título y descripción (ej. tipo de licencia).
/// La seleccionada lleva borde verde y fondo verde muy suave.
class AppOptionCard extends StatelessWidget {
  const AppOptionCard({
    super.key,
    required this.title,
    required this.description,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String description;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final background = selected ? AppTheme.primarySoft : AppTheme.surface;

    return Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: Material(
        color: background,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
          side: BorderSide(
            color: selected ? AppTheme.primary : AppTheme.border,
            width: selected ? 2 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          hoverColor: selected ? AppTheme.primarySoft : AppTheme.menuHover,
          highlightColor: AppTheme.primarySoft,
          splashColor: AppTheme.primarySoft,
          focusColor: AppTheme.menuHover,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Text(
                  title,
                  style: AppText.body2.copyWith(fontWeight: FontWeight.w600),
                ),
                Text(
                  description,
                  style: AppText.body2.copyWith(
                    fontSize: 13,
                    color: AppTheme.textSubtle,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
