import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';

/// Explica que el Administrador restablece la contraseña (SPEC: no hay
/// recuperación por correo).
Future<void> showLoginForgotPasswordDialog(BuildContext context) {
  final l10n = AppLocalizations.of(context);

  return showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: AppTheme.surface,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
      ),
      title: Text(l10n.loginForgotPassword, style: AppText.h2),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400),
        child: Text(l10n.loginForgotPasswordMessage, style: AppText.body2),
      ),
      actions: [
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.loginForgotPasswordClose),
        ),
      ],
    ),
  );
}
