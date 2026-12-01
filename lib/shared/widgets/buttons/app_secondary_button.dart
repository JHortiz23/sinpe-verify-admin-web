import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';

/// Botón secundario: fondo blanco, borde gris y texto oscuro en negrita.
///
/// [small] = 36 px de alto y texto de 13 px (acciones dentro de filas y
/// tarjetas). Normal = 44 px.
///
/// [destructive]: texto rojo y borde rojo suave (ej. "Suspender"). La acción
/// igual debe pedir confirmación.
class AppSecondaryButton extends StatelessWidget {
  const AppSecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.small = false,
    this.destructive = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool small;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: ButtonStyle(
        minimumSize: WidgetStatePropertyAll(Size(0, small ? 36 : 44)),
        padding: WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: small ? 12 : 16),
        ),
        // Deshabilitado (ej. "Atrás" en el primer paso): gris, como el prototipo.
        foregroundColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.disabled)
              ? AppTheme.textMuted
              : destructive
              ? AppTheme.alertFg
              : AppTheme.text,
        ),
        backgroundColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.disabled)
              ? AppTheme.border
              : AppTheme.surface,
        ),
        overlayColor: WidgetStateProperty.resolveWith(
          (states) => destructive
              ? AppTheme.dangerSurface
              : states.contains(WidgetState.pressed)
              ? AppTheme.border
              : AppTheme.menuHover,
        ),
        side: WidgetStateProperty.resolveWith(
          (states) => BorderSide(
            color: states.contains(WidgetState.disabled)
                ? AppTheme.border
                : destructive
                ? AppTheme.dangerBorder
                : AppTheme.borderStrong,
          ),
        ),
        textStyle: WidgetStatePropertyAll(
          AppText.button.copyWith(fontSize: small ? 13 : 14),
        ),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTheme.radiusSm),
          ),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: [
          if (icon != null) Icon(icon, size: small ? 16 : 18),
          Text(label),
        ],
      ),
    );
  }
}
