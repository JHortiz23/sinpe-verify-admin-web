import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/buttons/app_secondary_button.dart';

/// Diálogo de confirmación. Las acciones destructivas (suspender, revocar,
/// cancelar…) explican la consecuencia concreta en [body] y llevan el botón
/// en rojo ([destructive]).
///
/// Usar [AppConfirmDialog.show]: devuelve `true` si se confirmó.
class AppConfirmDialog extends StatelessWidget {
  const AppConfirmDialog({
    super.key,
    required this.title,
    required this.body,
    required this.confirmLabel,
    required this.cancelLabel,
    this.destructive = false,
    this.icon,
  });

  final String title;
  final String body;
  final String confirmLabel;
  final String cancelLabel;
  final bool destructive;
  final IconData? icon;

  static Future<bool> show(
    BuildContext context, {
    required String title,
    required String body,
    required String confirmLabel,
    required String cancelLabel,
    bool destructive = false,
    IconData? icon,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      barrierColor: AppTheme.overlayBarrier,
      builder: (_) => AppConfirmDialog(
        title: title,
        body: body,
        confirmLabel: confirmLabel,
        cancelLabel: cancelLabel,
        destructive: destructive,
        icon: icon,
      ),
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final (iconBg, iconFg) = destructive
        ? (AppTheme.alertBg, AppTheme.alertFg)
        : (AppTheme.menuActiveBg, AppTheme.primary);

    return Dialog(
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
                      color: iconBg,
                      borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                    ),
                    child: Icon(
                      icon ??
                          (destructive
                              ? LucideIcons.triangleAlert
                              : LucideIcons.circleCheck),
                      size: 20,
                      color: iconFg,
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
                style: AppText.body2.copyWith(
                  height: 1.55,
                  color: AppTheme.menuText,
                ),
              ),
              Wrap(
                alignment: WrapAlignment.end,
                spacing: 12,
                runSpacing: 8,
                children: [
                  AppSecondaryButton(
                    label: cancelLabel,
                    onPressed: () => Navigator.of(context).pop(false),
                  ),
                  FilledButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, 44),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      backgroundColor: destructive
                          ? AppTheme.alertFg
                          : AppTheme.primary,
                      foregroundColor: AppTheme.surface,
                    ),
                    child: Text(confirmLabel),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
