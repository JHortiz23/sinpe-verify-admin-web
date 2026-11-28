import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/domain/value_objects/menu_code.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_labels.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';

/// Contenido temporal de cada opción del menú mientras no exista su pantalla.
/// Al crear el módulo real, su `GoRoute` deja de usar este widget.
class SideMenuModulePlaceholder extends StatelessWidget {
  const SideMenuModulePlaceholder({super.key, required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isMobile = context.isMobile;

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.all(isMobile ? 16 : 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              SideMenuLabels.item(l10n, MenuCode(code)),
              style: AppText.h1.copyWith(fontSize: isMobile ? 22 : 28),
            ),
            const SizedBox(height: 6),
            Text(
              l10n.sideMenuModuleNotAvailable,
              style: AppText.body2.copyWith(color: AppTheme.textMuted),
            ),
          ],
        ),
      ),
    );
  }
}
