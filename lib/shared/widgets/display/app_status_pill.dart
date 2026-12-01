import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';

/// Tono de una [AppStatusPill]: fondo suave con texto oscuro del mismo color.
enum AppStatusTone { success, warning, danger, neutral }

/// Pastilla de estado ("Activa", "Vencida", "Vence en 12 días"…).
/// Siempre lleva palabra; el color solo acompaña. [icon] es opcional
/// (obligatorio en estados de transacción, SPEC R4).
class AppStatusPill extends StatelessWidget {
  const AppStatusPill({
    super.key,
    required this.label,
    required this.tone,
    this.icon,
  });

  final String label;
  final AppStatusTone tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (tone) {
      AppStatusTone.success => (AppTheme.successBg, AppTheme.successFg),
      AppStatusTone.warning => (AppTheme.pendingBg, AppTheme.pendingFg),
      AppStatusTone.danger => (AppTheme.alertBg, AppTheme.alertFg),
      AppStatusTone.neutral => (AppTheme.neutralBg, AppTheme.neutralFg),
    };

    return Container(
      height: 24,
      padding: const EdgeInsets.symmetric(horizontal: 9),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 5,
        children: [
          if (icon != null) Icon(icon, size: 13, color: fg),
          Text(
            label,
            maxLines: 1,
            softWrap: false,
            style: AppText.caption.copyWith(
              color: fg,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
