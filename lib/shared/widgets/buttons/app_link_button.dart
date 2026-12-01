import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';

/// Botón de texto verde sin borde, con flecha opcional: "Ver auditoría →"
/// o, con [back], "← Compañías" (volver a la pantalla anterior).
class AppLinkButton extends StatelessWidget {
  const AppLinkButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.showArrow = true,
    this.back = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool showArrow;
  final bool back;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: ButtonStyle(
        minimumSize: const WidgetStatePropertyAll(Size(0, 36)),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 12),
        ),
        foregroundColor: const WidgetStatePropertyAll(AppTheme.primary),
        overlayColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.pressed)
              ? AppTheme.menuActiveBg
              : AppTheme.primaryHover,
        ),
        textStyle: WidgetStatePropertyAll(
          AppText.button.copyWith(fontSize: 13),
        ),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTheme.radiusSm),
          ),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          if (showArrow && back) const Icon(LucideIcons.arrowLeft, size: 14),
          Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
          if (showArrow && !back) const Icon(LucideIcons.arrowRight, size: 14),
        ],
      ),
    );
  }
}
