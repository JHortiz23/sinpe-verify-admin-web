import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';

/// Pestaña de [AppTabBar].
class AppTabItem<T> {
  const AppTabItem({required this.value, required this.label, this.count});

  final T value;
  final String label;

  /// Número opcional junto al texto (ej. cantidad de usuarios).
  final int? count;
}

/// Pestañas subrayadas (la activa con línea verde), con desplazamiento
/// horizontal si no caben (móvil).
class AppTabBar<T> extends StatelessWidget {
  const AppTabBar({
    super.key,
    required this.tabs,
    required this.selected,
    required this.onSelected,
  });

  final List<AppTabItem<T>> tabs;
  final T selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppTheme.border)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          spacing: 4,
          children: [
            for (final tab in tabs)
              _Tab(
                label: tab.label,
                count: tab.count,
                isSelected: tab.value == selected,
                onTap: () => onSelected(tab.value),
              ),
          ],
        ),
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({
    required this.label,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final int? count;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppTheme.text : AppTheme.textSubtle;

    return Semantics(
      selected: isSelected,
      button: true,
      child: InkWell(
        onTap: onTap,
        hoverColor: AppTheme.menuHover,
        highlightColor: AppTheme.menuHover,
        splashColor: AppTheme.menuHover,
        focusColor: AppTheme.menuHover,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppTheme.radiusSm),
        ),
        child: Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                width: 2,
                color: isSelected
                    ? AppTheme.primary
                    : AppTheme.surface.withValues(alpha: 0),
              ),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 6,
            children: [
              Text(
                label,
                style: AppText.body2.copyWith(
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
              if (count != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.menuTagBg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '$count',
                    style: AppText.caption.copyWith(
                      color: AppTheme.textSubtle,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
