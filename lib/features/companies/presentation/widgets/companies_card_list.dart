import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/companies_actions.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/companies_cells.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_responsive_grid.dart';

/// Compañías como tarjetas (móvil, tablet y pantallas medianas), en tantas
/// columnas como quepan.
class CompaniesCardList extends StatelessWidget {
  const CompaniesCardList({
    super.key,
    required this.items,
    required this.now,
    required this.handlers,
    required this.busyIds,
  });

  final List<CompanyEntity> items;
  final DateTime now;
  final CompanyActionHandlers handlers;
  final Set<String> busyIds;

  @override
  Widget build(BuildContext context) {
    return AppResponsiveGrid(
      minItemWidth: 340,
      spacing: context.isMobile ? 12 : 16,
      children: [
        for (final company in items)
          _CompanyCard(
            company: company,
            now: now,
            handlers: handlers,
            isBusy: busyIds.contains(company.id),
          ),
      ],
    );
  }
}

class _CompanyCard extends StatelessWidget {
  const _CompanyCard({
    required this.company,
    required this.now,
    required this.handlers,
    required this.isBusy,
  });

  final CompanyEntity company;
  final DateTime now;
  final CompanyActionHandlers handlers;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final valueStyle = AppText.body2.copyWith(color: AppTheme.text);

    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    Text(
                      company.name,
                      style: AppText.body1.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      company.code,
                      style: companyCodeStyle().copyWith(fontSize: 13),
                    ),
                  ],
                ),
              ),
              CompanyStatusPill(status: company.status),
            ],
          ),
          const Divider(height: 1),
          _InfoRow(
            label: l10n.companiesColumnLicense,
            child: Wrap(
              spacing: 8,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                CompanyLicensePill(company: company, now: now),
                Text(
                  CompanyCellText.expires(company, now, locale),
                  style: valueStyle,
                ),
              ],
            ),
          ),
          _InfoRow(
            label: l10n.companiesColumnUsers,
            child: Text(
              l10n.companiesUsersCount(company.usersCount),
              style: valueStyle,
            ),
          ),
          _InfoRow(
            label: l10n.companiesColumnBank,
            child: CompanyBankStatus(company: company),
          ),
          _InfoRow(
            label: l10n.companiesColumnActivity,
            child: Text(
              CompanyCellText.activity(l10n, company, now, locale),
              style: valueStyle,
            ),
          ),
          const SizedBox(height: 2),
          CompanyActions(company: company, handlers: handlers, isBusy: isBusy),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        SizedBox(
          width: 124,
          child: Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              label,
              style: AppText.body2.copyWith(
                fontSize: 13,
                color: AppTheme.textSubtle,
              ),
            ),
          ),
        ),
        Expanded(child: child),
      ],
    );
  }
}
