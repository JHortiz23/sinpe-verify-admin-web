import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';

/// Barra superior blanca de las pantallas con sesión (alto mínimo 64 px,
/// borde inferior). Acomoda sus [children] en una fila.
///
/// Con [compact] (móvil) reduce los márgenes laterales y la separación.
class AppTopBar extends StatelessWidget {
  const AppTopBar({super.key, required this.children, this.compact = false});

  static const double minHeight = 64;

  final List<Widget> children;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppTheme.surface,
        border: Border(bottom: BorderSide(color: AppTheme.border)),
      ),
      child: SafeArea(
        bottom: false,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: minHeight),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: compact ? 12 : 24,
              vertical: 10,
            ),
            child: Row(spacing: compact ? 8 : 12, children: children),
          ),
        ),
      ),
    );
  }
}
