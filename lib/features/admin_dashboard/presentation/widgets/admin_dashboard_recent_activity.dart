import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sinpe_verify_admin_web/application/routes/route_names.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/core/entities/platform_activity_entity.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/presentation/widgets/admin_dashboard_labels.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/labels/app_labels.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/buttons/app_link_button.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_status_dot.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_empty_state.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';

/// Tarjeta "Actividad reciente": últimas acciones de la auditoría de
/// plataforma, con acceso a la auditoría completa.
class AdminDashboardRecentActivity extends StatelessWidget {
  const AdminDashboardRecentActivity({
    super.key,
    required this.items,
    required this.now,
  });

  final List<PlatformActivityEntity> items;

  /// Para decidir si una fecha se muestra como "Hoy".
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AppCard(
      padding: EdgeInsets.all(context.isMobile ? 16 : 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    l10n.adminDashboardActivityTitle,
                    style: AppText.h2,
                  ),
                ),
              ),
              AppLinkButton(
                label: l10n.adminDashboardActivityViewAudit,
                onPressed: () => context.goNamed(RouteNames.adminActivity),
              ),
            ],
          ),
          if (items.isEmpty)
            AppEmptyState(message: l10n.adminDashboardActivityEmpty)
          else
            for (final item in items) _ActivityRow(item: item, now: now),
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
    final base = AppText.body2.copyWith(
      fontSize: 13,
      height: 18 / 13,
      color: AppTheme.text,
    );
    final actor = item.actorName ?? l10n.commonSystem;
    final when = AdminDashboardLabels.when(l10n, item.createdAt, now, locale);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 5),
          child: AppStatusDot(color: AppTheme.primary),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  style: base,
                  children: [
                    TextSpan(
                      text: AppLabels.auditAction(l10n, item.action),
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    for (final detail in item.details)
                      TextSpan(text: ' · $detail'),
                  ],
                ),
              ),
              Text(
                '$actor · $when',
                style: AppText.caption.copyWith(color: AppTheme.textSubtle),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
