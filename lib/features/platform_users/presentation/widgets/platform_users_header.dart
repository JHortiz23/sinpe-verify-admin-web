import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';

/// Título "Usuarios", descripción y el botón "Crear usuario".
/// En móvil el botón va debajo, a todo el ancho.
class PlatformUsersHeader extends StatelessWidget {
  const PlatformUsersHeader({super.key, required this.onCreate});

  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isMobile = context.isMobile;

    final titles = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        Semantics(
          header: true,
          child: Text(
            l10n.platformUsersTitle,
            style: AppText.h1.copyWith(fontSize: isMobile ? 22 : 28),
          ),
        ),
        Text(
          l10n.platformUsersSubtitle,
          style: AppText.body2.copyWith(color: AppTheme.textSubtle),
        ),
      ],
    );

    final button = FilledButton.icon(
      onPressed: onCreate,
      icon: const Icon(LucideIcons.userPlus, size: 18),
      label: Text(l10n.platformUsersCreate),
      style: FilledButton.styleFrom(
        minimumSize: const Size(0, 44),
        padding: const EdgeInsets.symmetric(horizontal: 16),
      ),
    );

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [titles, button],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      spacing: 16,
      children: [
        Expanded(child: titles),
        button,
      ],
    );
  }
}
