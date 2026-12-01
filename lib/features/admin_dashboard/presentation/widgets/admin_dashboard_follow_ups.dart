import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sinpe_verify_admin_web/application/routes/route_names.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/entities/follow_up_entity.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/presentation/widgets/admin_dashboard_labels.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/buttons/app_secondary_button.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_status_dot.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_empty_state.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';

/// Tarjeta "Requieren seguimiento": licencias por vencer o vencidas y
/// conexiones bancarias caídas, cada una con acceso a su compañía.
class AdminDashboardFollowUps extends StatelessWidget {
  const AdminDashboardFollowUps({super.key, required this.items});

  final List<FollowUpEntity> items;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final horizontal = context.isMobile ? 16.0 : 20.0;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontal, vertical: 16),
            child: Semantics(
              header: true,
              child: Text(l10n.adminDashboardFollowUpsTitle, style: AppText.h2),
            ),
          ),
          const Divider(height: 1),
          if (items.isEmpty)
            AppEmptyState(message: l10n.adminDashboardFollowUpsEmpty)
          else
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0) const Divider(height: 1),
              _FollowUpRow(item: items[i], horizontalPadding: horizontal),
            ],
        ],
      ),
    );
  }
}

class _FollowUpRow extends StatelessWidget {
  const _FollowUpRow({required this.item, required this.horizontalPadding});

  final FollowUpEntity item;
  final double horizontalPadding;

  /// Pestaña del detalle de la compañía que se abre según el seguimiento.
  String get _tab => switch (item) {
    BankConnectionFollowUp() => 'bank_connections',
    LicenseExpiringFollowUp() || LicenseInactiveFollowUp() => 'license',
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dotColor = switch (item.severity) {
      FollowUpSeverity.warning => AppTheme.warningDot,
      FollowUpSeverity.critical => AppTheme.dangerDot,
    };

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: 12,
      ),
      child: Row(
        spacing: 12,
        children: [
          AppStatusDot(color: dotColor),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Text(
                  item.companyName,
                  style: AppText.body2.copyWith(fontWeight: FontWeight.w600),
                ),
                Text(
                  AdminDashboardLabels.followUp(l10n, item, locale),
                  style: AppText.body2.copyWith(
                    fontSize: 13,
                    color: AppTheme.textSubtle,
                  ),
                ),
              ],
            ),
          ),
          AppSecondaryButton(
            label: l10n.adminDashboardFollowUpViewCompany,
            small: true,
            onPressed: () => context.goNamed(
              RouteNames.adminCompanyDetail,
              pathParameters: {RoutePaths.companyIdParam: item.companyId},
              queryParameters: {RoutePaths.tabQuery: _tab},
            ),
          ),
        ],
      ),
    );
  }
}
