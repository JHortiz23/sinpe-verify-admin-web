import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';

/// Aviso de error dentro de un formulario o tarjeta (fondo suave + ícono + texto).
class AppInlineAlert extends StatelessWidget {
  const AppInlineAlert({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: AppTheme.alertBg,
          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 1),
              child: Icon(LucideIcons.triangleAlert, size: 16, color: AppTheme.alertFg),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                message,
                style: AppText.body2.copyWith(
                  color: AppTheme.alertFg,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
