import 'package:flutter/material.dart';

/// Grilla que acomoda tantas columnas como quepan con un ancho mínimo por
/// elemento (como `repeat(auto-fit, minmax(min, 1fr))` en CSS).
///
/// Todas las columnas miden lo mismo y los elementos de una misma fila
/// toman la altura del más alto.
class AppResponsiveGrid extends StatelessWidget {
  const AppResponsiveGrid({
    super.key,
    required this.children,
    required this.minItemWidth,
    this.spacing = 16,
    this.maxColumns,
  });

  final List<Widget> children;
  final double minItemWidth;
  final double spacing;
  final int? maxColumns;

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
          rows.add(
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: spacing,
                children: [
                  for (final item in rowItems) Expanded(child: item),
                  // Huecos para que la última fila conserve el ancho de columna.
                  for (var i = rowItems.length; i < columns; i++)
                    const Expanded(child: SizedBox()),
                ],
              ),
            ),
          );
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
