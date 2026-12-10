import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/features/licenses/domain/entities/license_entity.dart';
import 'package:sinpe_verify_admin_web/features/licenses/presentation/widgets/licenses_cells.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/labels/app_labels.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_responsive_grid.dart';

/// Licencias como tarjetas (móvil, tablet y pantallas medianas). Las que
/// vencen pronto llevan fondo y borde ámbar suave, como las filas de la tabla.
class LicensesCardList extends StatelessWidget {
  const LicensesCardList({
    super.key,
    required this.licenses,
    required this.now,
    required this.handlers,
    required this.busyIds,
  });

  final List<LicenseEntity> licenses;
  final DateTime now;
  final LicenseActionHandlers handlers;
  final Set<String> busyIds;

  @override
  Widget build(BuildContext context) {
    return AppResponsiveGrid(
      minItemWidth: 320,
      spacing: context.isMobile ? 12 : 16,
      children: [
        for (final license in licenses)
          _LicenseCard(
            license: license,
            now: now,
            handlers: handlers,
            isBusy: busyIds.contains(license.companyId),
          ),
      ],
    );
  }
}

class _LicenseCard extends StatelessWidget {
  const _LicenseCard({
    required this.license,
    required this.now,
    required this.handlers,
    required this.isBusy,
  });

  final LicenseEntity license;
  final DateTime now;
  final LicenseActionHandlers handlers;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final highlighted = license.expiresSoon(now);
    final value = AppText.body2.copyWith(color: AppTheme.text);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: highlighted ? AppTheme.warningSurface : AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        border: Border.all(
          color: highlighted ? AppTheme.warningBorder : AppTheme.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Expanded(
                child: LicenseCompanyName(
                  name: license.companyName,
                  onTap: () => handlers.onOpenCompany(license),
                ),
              ),
              LicenseStatusPill(license: license, now: now),
            ],
          ),
          Divider(
            height: 1,
            color: highlighted ? AppTheme.warningBorder : AppTheme.border,
          ),
          _InfoRow(
            label: l10n.licensesColumnPlan,
            child: Text(
              AppLabels.licensePlan(l10n, license.plan),
              style: value,
            ),
          ),
          _InfoRow(
            label: l10n.licensesCardPeriod,
            child: Text(
              l10n.licensesPeriod(
                AppLabels.shortDate(license.startsAt, now, locale),
                AppLabels.shortDate(license.endsAt, now, locale),
              ),
              style: value,
            ),
          ),
          _InfoRow(
            label: l10n.licensesColumnRemaining,
            child: LicenseRemainingText(license: license, now: now),
          ),
          _InfoRow(
            label: l10n.licensesCardLimits,
            child: Text(
              l10n.licensesLimits(license.maxUsers, license.maxLocations),
              style: value,
            ),
          ),
          LicenseActions(license: license, handlers: handlers, isBusy: isBusy),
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
          width: 96,
          child: Text(
            label,
            style: AppText.body2.copyWith(
              fontSize: 13,
              color: AppTheme.textSubtle,
            ),
          ),
        ),
        Expanded(child: child),
      ],
    );
  }
}
