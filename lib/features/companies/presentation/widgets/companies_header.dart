import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/loading/app_skeleton_box.dart';

/// Título "Compañías", totales ("6 compañías · 5 activas") y el botón
/// "Crear compañía". En móvil el botón va debajo, a todo el ancho.
class CompaniesHeader extends StatelessWidget {
  const CompaniesHeader({
    super.key,
    required this.totalCount,
    required this.activeCount,
    required this.onCreate,
  });

  /// Nulos mientras carga.
  final int? totalCount;
  final int? activeCount;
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
            l10n.companiesTitle,
            style: AppText.h1.copyWith(fontSize: isMobile ? 22 : 28),
          ),
        ),
        if (totalCount == null || activeCount == null)
          const AppSkeletonBox(width: 180, height: 14)
        else
          Text(
            '${l10n.companiesCount(totalCount!)} · ${l10n.companiesActiveCount(activeCount!)}',
            style: AppText.body2.copyWith(color: AppTheme.textSubtle),
          ),
      ],
    );

    final button = FilledButton.icon(
      onPressed: onCreate,
      icon: const Icon(LucideIcons.plus, size: 18),
      label: Text(l10n.companiesCreate),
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
