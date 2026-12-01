import 'package:flutter/material.dart';

/// Grilla que acomoda tantas columnas como quepan con un ancho mínimo por
/// elemento (como `repeat(auto-fit, minmax(min, 1fr))` en CSS).
///
/// Todas las columnas miden lo mismo. Con [equalHeight] (por defecto) los
/// elementos de una misma fila toman la altura del más alto; desactivarlo
/// para campos de formulario (su altura cambia al mostrar un error).
class AppResponsiveGrid extends StatelessWidget {
  const AppResponsiveGrid({
    super.key,
    required this.children,
    required this.minItemWidth,
    this.spacing = 16,
    this.maxColumns,
    this.equalHeight = true,
  });

  final List<Widget> children;
  final double minItemWidth;
  final double spacing;
  final int? maxColumns;
  final bool equalHeight;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final fit =
            ((constraints.maxWidth + spacing) / (minItemWidth + spacing))
                .floor();
        final columns = fit.clamp(
          1,
          maxColumns ?? children.length.clamp(1, 1 << 20),
        );

        final rows = <Widget>[];
        for (var start = 0; start < children.length; start += columns) {
          final rowItems = children.sublist(
            start,
            (start + columns).clamp(0, children.length),
          );
          final row = Row(
            crossAxisAlignment: equalHeight
                ? CrossAxisAlignment.stretch
                : CrossAxisAlignment.start,
            spacing: spacing,
            children: [
              for (final item in rowItems) Expanded(child: item),
              // Huecos para que la última fila conserve el ancho de columna.
              for (var i = rowItems.length; i < columns; i++)
                const Expanded(child: SizedBox()),
            ],
          );
          rows.add(equalHeight ? IntrinsicHeight(child: row) : row);
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: spacing,
          children: rows,
        );
      },
    );
  }
}
