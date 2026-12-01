import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/buttons/app_secondary_button.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';

/// Tarjeta para cuando no se pudo cargar el contenido de una pantalla:
/// la causa y el botón para reintentar.
class AppLoadError extends StatelessWidget {
  const AppLoadError({
    super.key,
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Column(
        spacing: 12,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: AppTheme.alertBg,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              LucideIcons.cloudOff,
              size: 20,
              color: AppTheme.alertFg,
            ),
          ),
          Text(
            message,
            textAlign: TextAlign.center,
            style: AppText.body2.copyWith(color: AppTheme.text),
          ),
          AppSecondaryButton(
            label: retryLabel,
            icon: LucideIcons.refreshCw,
            small: true,
            onPressed: onRetry,
          ),
        ],
      ),
    );
  }
}
