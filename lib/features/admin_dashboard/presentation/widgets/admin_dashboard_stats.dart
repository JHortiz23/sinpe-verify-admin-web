import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sinpe_verify_admin_web/application/routes/route_names.dart';
import 'package:sinpe_verify_admin_web/core/utils/formatters.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/entities/platform_stats_entity.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_stat_card.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_responsive_grid.dart';

/// Tarjetas de métricas de la plataforma. Se acomodan en tantas columnas
/// como quepan (6 en escritorio ancho, 2 en móvil).
class AdminDashboardStats extends StatelessWidget {
  const AdminDashboardStats({super.key, required this.stats});

  final PlatformStatsEntity stats;

  /// Ancho mínimo de cada tarjeta (también lo usa el esqueleto de carga).
  static double minCardWidth(BuildContext context) =>
      context.isMobile ? 140 : 170;
  static double spacing(BuildContext context) => context.isMobile ? 12 : 16;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    String n(int value) => AppFormatters.count(value, locale);

    return AppResponsiveGrid(
      minItemWidth: minCardWidth(context),
      spacing: spacing(context),
      children: [
        AppStatCard(
          label: l10n.adminDashboardStatCompanies,
          value: n(stats.companiesTotal),
          detail: l10n.adminDashboardStatCompaniesDetail(
            n(stats.companiesActive),
            n(stats.companiesSuspended),
          ),
          onTap: () => context.goNamed(RouteNames.adminCompanies),
        ),
        AppStatCard(
          label: l10n.adminDashboardStatUsers,
          value: n(stats.usersActive),
          detail: l10n.adminDashboardStatUsersDetail,
          onTap: () => context.goNamed(RouteNames.adminUsers),
        ),
        AppStatCard(
          label: l10n.adminDashboardStatTransactions,
          value: n(stats.transactionsTotal),
          detail: l10n.adminDashboardStatTransactionsDetail,
        ),
        AppStatCard(
          label: l10n.adminDashboardStatNewCompanies,
          value: n(stats.companiesNewThisMonth),
          detail: l10n.adminDashboardStatNewCompaniesDetail,
        ),
        AppStatCard(
          label: l10n.adminDashboardStatExpiringLicenses,
          value: n(stats.licensesExpiringSoon),
          actionLabel: l10n.adminDashboardStatExpiringLicensesAction,
          tone: AppStatCardTone.warning,
          onTap: () => context.goNamed(RouteNames.adminLicenses),
        ),
        AppStatCard(
          label: l10n.adminDashboardStatBankDown,
          value: n(stats.companiesBankDown),
          detail: l10n.adminDashboardStatBankDownDetail,
          tone: AppStatCardTone.danger,
        ),
      ],
    );
  }
}
