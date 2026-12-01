import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';

/// Opción de [AppFilterChips].
class AppFilterChipOption<T> {
  const AppFilterChipOption({required this.value, required this.label});

  final T value;
  final String label;
}

/// Filtros de selección única en forma de pastillas ("Todas", "Activas"…).
/// La seleccionada va en oscuro. Pasan a la línea siguiente si no caben.
class AppFilterChips<T> extends StatelessWidget {
  const AppFilterChips({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
    required this.semanticLabel,
  });

  final List<AppFilterChipOption<T>> options;
  final T selected;
  final ValueChanged<T> onSelected;

  /// Nombre del grupo para lectores de pantalla (ej. "Filtrar por estado").
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: semanticLabel,
      child: Wrap(
        spacing: 6,
        runSpacing: 6,
        children: [
          for (final option in options)
            _Chip(
              label: option.label,
              isSelected: option.value == selected,
              onTap: () => onSelected(option.value),
            ),
        ],
      ),
    );
  }
}

class _Chip extends StatefulWidget {
  const _Chip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<_Chip> createState() => _ChipState();
}

class _ChipState extends State<_Chip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final selected = widget.isSelected;
    final borderColor = selected
        ? AppTheme.text
        : _hovered
        ? AppTheme.borderHover
        : AppTheme.border;

    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? AppTheme.text : AppTheme.surface,
        shape: StadiumBorder(side: BorderSide(color: borderColor)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: widget.onTap,
          onHover: (value) => setState(() => _hovered = value),
          // Sin capa de hover: lo indica el borde (no usar Colors.transparent).
          hoverColor: selected ? AppTheme.text : AppTheme.surface,
          highlightColor: selected ? AppTheme.text : AppTheme.menuHover,
          splashColor: selected ? AppTheme.text : AppTheme.menuHover,
          focusColor: selected ? AppTheme.text : AppTheme.menuHover,
          // Sin `alignment`: un Container alineado se estira a todo el ancho.
          child: Container(
            height: 34,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Center(
              widthFactor: 1,
              child: Text(
                widget.label,
                style: AppText.body2.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: selected ? AppTheme.surface : AppTheme.menuText,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
