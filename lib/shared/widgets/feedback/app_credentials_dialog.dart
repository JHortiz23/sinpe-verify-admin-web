import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/buttons/app_secondary_button.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_credentials_panel.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_notice.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_toast.dart';

/// Diálogo con credenciales temporales para entregar (ej. tras restablecer
/// una contraseña). Se muestran una sola vez; se pueden copiar.
abstract final class AppCredentialsDialog {
  static Future<void> show(
    BuildContext context, {
    required String title,
    required String body,
    required List<AppCredentialItem> items,
    required String note,
    required String copyLabel,
    required String copyText,
    required String copiedMessage,
    required String closeLabel,
  }) {
    return showDialog<void>(
      context: context,
      barrierColor: AppTheme.overlayBarrier,
      // Se cierra solo con el botón, para no perder la contraseña por un clic afuera.
      barrierDismissible: false,
      builder: (dialogContext) => Dialog(
        backgroundColor: AppTheme.surface,
        surfaceTintColor: AppTheme.surface,
        shadowColor: AppTheme.overlayShadow,
        elevation: 8,
        alignment: Alignment.topCenter,
        insetPadding: const EdgeInsets.fromLTRB(16, 80, 16, 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 16,
              children: [
                Row(
                  spacing: 12,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppTheme.successBg,
                        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                      ),
                      child: const Icon(
                        LucideIcons.keyRound,
                        size: 20,
                        color: AppTheme.successFg,
                      ),
                    ),
                    Expanded(
                      child: Semantics(
                        header: true,
                        child: Text(title, style: AppText.h2),
                      ),
                    ),
                  ],
                ),
                Text(
                  body,
                  style: AppText.body2.copyWith(color: AppTheme.menuText),
                ),
                AppCredentialsPanel(items: items),
                AppNotice(
                  icon: LucideIcons.lock,
                  tone: AppNoticeTone.warning,
                  message: note,
                ),
                Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    AppSecondaryButton(
                      label: copyLabel,
                      icon: LucideIcons.copy,
                      onPressed: () async {
                        await Clipboard.setData(ClipboardData(text: copyText));
                        if (context.mounted) {
                          AppToast.show(context, copiedMessage);
                        }
                      },
                    ),
                    FilledButton(
                      onPressed: () => Navigator.of(dialogContext).pop(),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 44),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                      ),
                      child: Text(closeLabel),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
