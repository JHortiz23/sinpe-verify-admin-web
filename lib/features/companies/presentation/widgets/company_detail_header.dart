import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/utils/formatters.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_detail_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/companies_cells.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/buttons/app_secondary_button.dart';

/// Nombre de la compañía con su estado y licencia, código y fecha de alta,
/// y las acciones "Revocar accesos" y "Suspender" / "Reactivar".
class CompanyDetailHeader extends StatelessWidget {
  const CompanyDetailHeader({
    super.key,
    required this.detail,
    required this.now,
    required this.isBusy,
    required this.onRevokeAccess,
    required this.onToggleStatus,
  });

  final CompanyDetailEntity detail;
  final DateTime now;

  /// Mientras se procesa una acción, los botones se desactivan.
  final bool isBusy;
  final VoidCallback onRevokeAccess;
  final VoidCallback onToggleStatus;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final company = detail.company;
    final isMobile = context.isMobile;

    final titles = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 6,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Semantics(
              header: true,
              child: Text(
                company.name,
                style: AppText.h1.copyWith(fontSize: isMobile ? 22 : 28),
              ),
            ),
            CompanyStatusPill(status: company.status),
            CompanyLicensePill(company: company, now: now, withLabel: true),
          ],
        ),
        Text(
          l10n.companyDetailCreatedOn(
            company.code,
            AppFormatters.mediumDate(detail.createdAt, locale),
          ),
          style: companyCodeStyle(),
        ),
      ],
    );

    final actions = Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        AppSecondaryButton(
          label: l10n.companiesActionRevoke,
          onPressed: isBusy ? null : onRevokeAccess,
        ),
        AppSecondaryButton(
          label: company.isActive
              ? l10n.companiesActionSuspend
              : l10n.companiesActionReactivate,
          destructive: company.isActive,
          onPressed: isBusy ? null : onToggleStatus,
        ),
      ],
    );

    // Pantallas angostas: acciones debajo del título.
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 760) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 14,
            children: [titles, actions],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          spacing: 16,
          children: [
            Expanded(child: titles),
            actions,
          ],
        );
      },
    );
  }
}
