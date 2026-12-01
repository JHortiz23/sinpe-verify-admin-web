import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/entities/platform_activity_entity.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/labels/app_labels.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_empty_state.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';

/// Pestaña Actividad: auditoría de plataforma de esta compañía (quién hizo
/// qué y cuándo), la más reciente primero.
class CompanyDetailActivityTab extends StatelessWidget {
  const CompanyDetailActivityTab({
    super.key,
    required this.activity,
    required this.now,
  });

  final List<PlatformActivityEntity> activity;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    if (activity.isEmpty) {
      return AppCard(
        child: AppEmptyState(message: l10n.companyDetailActivityEmpty),
      );
    }

    return AppCard(
      child: Column(
        children: [
          for (var i = 0; i < activity.length; i++) ...[
            if (i > 0) const Divider(height: 1),
            _ActivityRow(item: activity[i], now: now),
          ],
        ],
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({required this.item, required this.now});

  final PlatformActivityEntity item;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final who = item.actorName ?? l10n.commonSystem;
    final when = AppLabels.relativeTime(l10n, item.createdAt, now, locale);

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
