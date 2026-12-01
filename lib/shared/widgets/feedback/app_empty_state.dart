import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';

/// Mensaje centrado para listas sin elementos (ej. "Todo en orden.").
class AppEmptyState extends StatelessWidget {
  const AppEmptyState({super.key, required this.message, this.icon});

  final String message;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 10,
          children: [
            if (icon != null) Icon(icon, size: 24, color: AppTheme.textMuted),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppText.body2.copyWith(color: AppTheme.textSubtle),
            ),
          ],
        ),
      ),
    );
  }
}
