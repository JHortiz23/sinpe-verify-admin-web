import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/entities/bank_connection_status.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/labels/app_labels.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_status_dot.dart';

/// Estado de la conexión bancaria: punto de color + texto
/// ("● Conectada · 3 locales"). Verde = conectada, ámbar = error de
/// sincronización, rojo = caída.
class AppBankStatus extends StatelessWidget {
  const AppBankStatus({super.key, required this.status, this.suffix});

  final BankConnectionStatus status;

  /// Texto extra después del estado (ej. "3 locales").
  final String? suffix;

  static Color colorFor(BankConnectionStatus status) => !status.isDown
      ? AppTheme.successDot
      : status.isCritical
      ? AppTheme.dangerDot
      : AppTheme.warningDot;

  @override
  Widget build(BuildContext context) {
    final label = AppLabels.bankStatus(AppLocalizations.of(context), status);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: AppStatusDot(color: colorFor(status)),
        ),
        Flexible(
          child: Text(
            suffix == null ? label : '$label · $suffix',
            style: AppText.body2.copyWith(color: AppTheme.text),
          ),
        ),
      ],
    );
  }
}
