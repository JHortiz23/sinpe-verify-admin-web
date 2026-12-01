import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_responsive_grid.dart';

/// Dato de [AppCredentialsPanel].
class AppCredentialItem {
  const AppCredentialItem({
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  final String label;
  final String value;

  /// Usuario y contraseña van grandes y con cifras tabulares.
  final bool emphasize;
}

/// Recuadro gris con credenciales para entregar (administrador, usuario,
/// contraseña temporal). El texto se puede seleccionar y copiar.
class AppCredentialsPanel extends StatelessWidget {
  const AppCredentialsPanel({super.key, required this.items});

  final List<AppCredentialItem> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.bg,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        border: Border.all(color: AppTheme.border),
      ),
      child: AppResponsiveGrid(
        minItemWidth: 150,
        spacing: 12,
        equalHeight: false,
        children: [
          for (final item in items)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Text(
                  item.label,
                  style: AppText.body2.copyWith(
                    fontSize: 13,
                    color: AppTheme.textSubtle,
                  ),
                ),
                SelectableText(
                  item.value,
                  style: item.emphasize
                      ? AppText.amount(fontSize: 18)
                      : AppText.body2.copyWith(fontWeight: FontWeight.w500),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
