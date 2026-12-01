import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';

/// Tono de un [AppNotice].
enum AppNoticeTone { neutral, warning, success }

/// Nota informativa con ícono (ej. "Generamos una contraseña temporal…").
/// Para errores de formulario usar `AppInlineAlert`.
class AppNotice extends StatelessWidget {
  const AppNotice({
    super.key,
    required this.message,
    required this.icon,
    this.tone = AppNoticeTone.neutral,
  });

  final String message;
  final IconData icon;
  final AppNoticeTone tone;

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (tone) {
      AppNoticeTone.neutral => (AppTheme.neutralBg, AppTheme.neutralFg),
      AppNoticeTone.warning => (AppTheme.pendingBg, AppTheme.pendingFg),
      AppNoticeTone.success => (AppTheme.successBg, AppTheme.successFg),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(icon, size: 18, color: fg),
          ),
          Expanded(
            child: Text(
              message,
              style: AppText.body2.copyWith(
                fontSize: 13,
                height: 1.5,
                color: fg,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
