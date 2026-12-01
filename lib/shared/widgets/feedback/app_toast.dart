import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';

/// Tipo de aviso: define el ícono.
enum AppToastKind { success, warning, error }

/// Aviso breve oscuro abajo de la pantalla (confirmación de una acción).
/// Escritorio: abajo a la derecha; móvil: centrado sobre la barra inferior.
abstract final class AppToast {
  static void show(
    BuildContext context,
    String message, {
    AppToastKind kind = AppToastKind.success,
  }) {
    final (icon, color) = switch (kind) {
      AppToastKind.success => (LucideIcons.circleCheck, AppTheme.successDot),
      AppToastKind.warning => (LucideIcons.triangleAlert, AppTheme.adminAccent),
      AppToastKind.error => (LucideIcons.circleX, AppTheme.dangerDot),
    };
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = context.isMobile;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppTheme.toastBg,
          elevation: 4,
          duration: const Duration(seconds: 4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTheme.radiusMd),
          ),
          margin: isMobile
              ? const EdgeInsets.fromLTRB(16, 0, 16, 84)
              : EdgeInsets.only(
                  left: (width - 440).clamp(16, width),
                  right: 20,
                  bottom: 20,
                ),
          content: Row(
            spacing: 10,
            children: [
              Icon(icon, size: 18, color: color),
              Expanded(
                child: Text(
                  message,
                  style: AppText.body2.copyWith(color: AppTheme.surface),
                ),
              ),
            ],
          ),
        ),
      );
  }
}
