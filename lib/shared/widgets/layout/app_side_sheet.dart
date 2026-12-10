import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';

/// Panel que entra desde la derecha para crear o editar algo sin salir de
/// la pantalla (460 px; a pantalla completa en móvil). Encabezado con
/// título y "cerrar", cuerpo desplazable y pie con los botones.
///
/// Usar [AppSideSheet.show]: devuelve lo que el panel pase a `Navigator.pop`.
class AppSideSheet extends StatelessWidget {
  const AppSideSheet({
    super.key,
    required this.title,
    required this.closeTooltip,
    required this.body,
    required this.footer,
  });

  static const double width = 460;

  final String title;
  final String closeTooltip;
  final Widget body;

  /// Botones (ej. "Cancelar" y "Guardar"), alineados a la derecha.
  final List<Widget> footer;

  static Future<T?> show<T>(
    BuildContext context, {
    required WidgetBuilder builder,
    required String barrierLabel,
  }) {
    return showGeneralDialog<T>(
      context: context,
      barrierDismissible: true,
      barrierLabel: barrierLabel,
      barrierColor: AppTheme.overlayBarrier,
      transitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (context, _, _) => builder(context),
      transitionBuilder: (context, animation, _, child) => SlideTransition(
        position: Tween(begin: const Offset(1, 0), end: Offset.zero).animate(
          CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
        ),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: Material(
        color: AppTheme.surface,
        elevation: 8,
        shadowColor: AppTheme.overlayShadow,
        child: SizedBox(
          width: isMobile ? double.infinity : width,
          height: double.infinity,
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 14, 12, 14),
                  decoration: const BoxDecoration(
                    border: Border(bottom: BorderSide(color: AppTheme.border)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Semantics(
                          header: true,
                          child: Text(title, style: AppText.h2),
                        ),
                      ),
                      IconButton(
                        tooltip: closeTooltip,
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(LucideIcons.x, size: 20),
                        color: AppTheme.menuText,
                        style: IconButton.styleFrom(
                          hoverColor: AppTheme.menuHover,
                          highlightColor: AppTheme.border,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: body,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  decoration: const BoxDecoration(
                    border: Border(top: BorderSide(color: AppTheme.border)),
                  ),
                  child: Wrap(
                    alignment: WrapAlignment.end,
                    spacing: 12,
                    runSpacing: 8,
                    children: footer,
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
