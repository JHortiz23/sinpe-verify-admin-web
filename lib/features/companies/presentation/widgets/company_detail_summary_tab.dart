import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/core/utils/formatters.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_detail_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/companies_cells.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_stat_card.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_notice.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_responsive_grid.dart';

/// Pestaña Resumen: solo conteos (transacciones, clientes, usuarios,
/// locales, última actividad). Nunca datos personales de clientes (R6).
class CompanyDetailSummaryTab extends StatelessWidget {
  const CompanyDetailSummaryTab({
    super.key,
    required this.detail,
    required this.now,
  });

  final CompanyDetailEntity detail;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    String n(int value) => AppFormatters.count(value, locale);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16,
      children: [
        AppResponsiveGrid(
          minItemWidth: context.isMobile ? 140 : 180,
          spacing: context.isMobile ? 12 : 16,
          children: [
            AppStatCard(
              label: l10n.companyDetailStatTransactions,
              value: n(detail.transactionsTotal),
              valueFontSize: 24,
            ),
            AppStatCard(
              label: l10n.companyDetailStatCustomers,
              value: n(detail.customersTotal),
              valueFontSize: 24,
            ),
            AppStatCard(
              label: l10n.companyDetailStatActiveUsers,
              value: l10n.companyDetailOfLimit(
                detail.activeUsersCount,
                detail.maxUsers,
              ),
              valueFontSize: 24,
            ),
            AppStatCard(
              label: l10n.companyDetailStatLocations,
              value: l10n.companyDetailOfLimit(
                detail.locations.length,
                detail.maxLocations,
              ),
              valueFontSize: 24,
            ),
            AppStatCard(
              label: l10n.companyDetailStatLastActivity,
              value: CompanyCellText.activity(
                l10n,
                detail.company,
                now,
                locale,
              ),
              valueFontSize: 18,
            ),
          ],
        ),
        AppNotice(
          icon: LucideIcons.shieldCheck,
          message: l10n.companyDetailPrivacyNote,
        ),
      ],
    );
  }
}
