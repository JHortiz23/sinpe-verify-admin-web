import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/entities/license.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/company_create_form.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/labels/app_labels.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/inputs/app_date_field.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/inputs/app_option_card.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/inputs/app_text_field.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_responsive_grid.dart';

/// Paso 2 · Licencia: tipo (Básica / Pro / Empresa), fechas y límites.
/// Elegir un tipo propone sus límites; se pueden ajustar.
class CompanyCreateLicenseStep extends StatelessWidget {
  const CompanyCreateLicenseStep({
    super.key,
    required this.form,
    required this.today,
    required this.onChanged,
    required this.onSubmit,
  });

  final CompanyCreateForm form;
  final DateTime today;

  /// Avisa a la página que cambió el plan o una fecha (para redibujar).
  final VoidCallback onChanged;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final v = CompanyCreateValidators(l10n);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8,
          children: [
            Text(
              l10n.companyCreatePlanLabel,
              style: AppText.body2.copyWith(
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
            AppResponsiveGrid(
              minItemWidth: 170,
              spacing: 10,
              children: [
                for (final plan in LicensePlan.values)
                  AppOptionCard(
                    title: AppLabels.licensePlan(l10n, plan),
                    description: l10n.companyCreatePlanLimits(
                      plan.defaultMaxUsers,
                      plan.defaultMaxLocations,
                    ),
                    selected: form.plan == plan,
                    onTap: () {
                      form.selectPlan(plan);
                      onChanged();
                    },
                  ),
              ],
            ),
          ],
        ),
        AppResponsiveGrid(
          minItemWidth: 170,
          equalHeight: false,
          children: [
            AppDateField(
              label: l10n.companyCreateStart,
              value: form.startsAt,
              firstDate: DateTime(today.year - 1),
              lastDate: DateTime(today.year + 10),
              onChanged: (date) {
                form.startsAt = date;
                onChanged();
              },
            ),
            AppDateField(
              label: l10n.companyCreateEnd,
              value: form.endsAt,
              firstDate: DateTime(today.year - 1),
              lastDate: DateTime(today.year + 10),
              validator: (_) => v.licenseEnd(form, today),
              onChanged: (date) {
                form.endsAt = date;
                onChanged();
              },
            ),
            AppTextField(
              label: l10n.companyCreateMaxUsers,
              controller: form.maxUsers,
              numeric: true,
              maxLength: 3,
              inputFormatters: CompanyCreateFormatters.digits,
              keyboardType: TextInputType.number,
              validator: v.positiveInt,
              textInputAction: TextInputAction.next,
              onSubmitted: (_) => onSubmit(),
            ),
            AppTextField(
              label: l10n.companyCreateMaxLocations,
              controller: form.maxLocations,
              numeric: true,
              maxLength: 3,
              inputFormatters: CompanyCreateFormatters.digits,
              keyboardType: TextInputType.number,
              validator: v.positiveInt,
              textInputAction: TextInputAction.next,
              onSubmitted: (_) => onSubmit(),
            ),
          ],
        ),
      ],
    );
  }
}
