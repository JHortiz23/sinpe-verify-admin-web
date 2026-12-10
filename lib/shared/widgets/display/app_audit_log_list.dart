import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/entities/platform_activity_entity.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/labels/app_labels.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_empty_state.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';

/// Registros de auditoría en una tarjeta: acción en negrita, detalle, y
/// quién y cuándo (fecha y hora exactas: "Hoy 10:46", "20 nov 16:00").
/// En angosto, quién y cuándo van debajo.
class AppAuditLogList extends StatelessWidget {
  const AppAuditLogList({
    super.key,
    required this.items,
    required this.now,
    required this.emptyMessage,
  });

  final List<PlatformActivityEntity> items;
  final DateTime now;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return AppCard(child: AppEmptyState(message: emptyMessage));
    }
    return AppCard(
      child: Column(
        // Stretch: sin esto, en angosto cada registro queda centrado.
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const Divider(height: 1),
            _AuditRow(item: items[i], now: now),
          ],
        ],
      ),
    );
  }
}

class _AuditRow extends StatelessWidget {
  const _AuditRow({required this.item, required this.now});

  final PlatformActivityEntity item;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final who = item.actorName ?? l10n.commonSystem;
    final when = AppLabels.dateTime(l10n, item.createdAt, now, locale);

    final what = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 2,
      children: [
        Text(
          AppLabels.auditAction(l10n, item.action),
          style: AppText.body2.copyWith(fontWeight: FontWeight.w600),
        ),
        if (item.details.isNotEmpty)
          Text(
            item.details.join(' · '),
            style: AppText.body2.copyWith(
              fontSize: 13,
              color: AppTheme.textSubtle,
            ),
          ),
      ],
    );
    final meta = Text(
      '$who · $when',
      style: AppText.caption.copyWith(color: AppTheme.textSubtle),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 520) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [what, meta],
            );
          }
          return Row(
            spacing: 12,
            children: [
              Expanded(child: what),
              meta,
            ],
          );
        },
      ),
    );
  }
}
