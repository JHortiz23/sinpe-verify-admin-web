import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/entities/platform_activity_entity.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/labels/app_labels.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';

/// Auditoría en tabla (Acción · Detalle · Actor · Fecha y hora) para
/// pantallas anchas. En angosto la página usa `AppAuditLogList`.
class PlatformActivityTable extends StatelessWidget {
  const PlatformActivityTable({
    super.key,
    required this.items,
    required this.now,
  });

  final List<PlatformActivityEntity> items;
  final DateTime now;

  /// Ancho mínimo del contenido para la tabla.
  static const double minWidth = 760;

  static Widget _row(List<Widget> cells) => Row(
    spacing: 16,
    children: [
      Expanded(flex: 14, child: cells[0]),
      Expanded(flex: 20, child: cells[1]),
      Expanded(flex: 12, child: cells[2]),
      Expanded(flex: 10, child: cells[3]),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final header = AppText.caption.copyWith(
      color: AppTheme.textSubtle,
      fontWeight: FontWeight.w600,
    );
    final muted = AppText.body2.copyWith(color: AppTheme.textSubtle);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            constraints: const BoxConstraints(minHeight: 40),
            color: AppTheme.bg,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _row([
              Text(l10n.platformActivityColumnAction, style: header),
              Text(l10n.platformActivityColumnDetail, style: header),
              Text(l10n.platformActivityColumnActor, style: header),
              Text(l10n.platformActivityColumnDate, style: header),
            ]),
          ),
          for (final item in items) ...[
            const Divider(height: 1),
            Container(
              constraints: const BoxConstraints(minHeight: 54),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              alignment: Alignment.centerLeft,
              child: _row([
                Text(
                  AppLabels.auditAction(l10n, item.action),
                  style: AppText.body2.copyWith(fontWeight: FontWeight.w600),
                ),
                Text(item.details.join(' · '), style: muted),
                Text(
                  item.actorName ?? l10n.commonSystem,
                  style: AppText.body2.copyWith(color: AppTheme.text),
                ),
                Text(
                  AppLabels.dateTime(l10n, item.createdAt, now, locale),
                  style: muted.copyWith(
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ]),
            ),
          ],
        ],
      ),
    );
  }
}
