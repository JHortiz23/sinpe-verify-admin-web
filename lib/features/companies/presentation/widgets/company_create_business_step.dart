import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/company_create_form.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/inputs/app_text_field.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_responsive_grid.dart';

/// Paso 1 · Datos del negocio: nombre comercial, razón social, cédula
/// jurídica (obligatorios), teléfono, correo y dirección.
class CompanyCreateBusinessStep extends StatelessWidget {
  const CompanyCreateBusinessStep({
    super.key,
    required this.form,
    required this.onSubmit,
  });

  final CompanyCreateForm form;

  /// Enter en un campo de una línea = "Siguiente".
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final v = CompanyCreateValidators(l10n);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16,
      children: [
        AppResponsiveGrid(
          minItemWidth: 220,
          equalHeight: false,
          children: [
            AppTextField(
              label: l10n.companyCreateTradeName,
              hintText: l10n.companyCreateTradeNameHint,
              controller: form.tradeName,
              isRequired: true,
              maxLength: 120,
              validator: v.required,
              textInputAction: TextInputAction.next,
              onSubmitted: (_) => onSubmit(),
            ),
            AppTextField(
              label: l10n.companyCreateLegalName,
              hintText: l10n.companyCreateLegalNameHint,
              controller: form.legalName,
              isRequired: true,
              maxLength: 160,
              validator: v.required,
              textInputAction: TextInputAction.next,
              onSubmitted: (_) => onSubmit(),
            ),
            AppTextField(
              label: l10n.companyCreateLegalId,
              hintText: l10n.companyCreateLegalIdHint,
              controller: form.legalId,
              isRequired: true,
              numeric: true,
              maxLength: 12,
              inputFormatters: CompanyCreateFormatters.legalId,
              keyboardType: TextInputType.number,
              validator: v.legalId,
              textInputAction: TextInputAction.next,
              onSubmitted: (_) => onSubmit(),
            ),
            AppTextField(
              label: l10n.companyCreatePhone,
              hintText: l10n.companyCreatePhoneHint,
              controller: form.phone,
              numeric: true,
              maxLength: 10,
              inputFormatters: CompanyCreateFormatters.phone,
              keyboardType: TextInputType.phone,
              autofillHints: const [AutofillHints.telephoneNumber],
              validator: v.optionalPhone,
              textInputAction: TextInputAction.next,
              onSubmitted: (_) => onSubmit(),
            ),
            AppTextField(
              label: l10n.companyCreateEmail,
              hintText: l10n.companyCreateEmailHint,
              controller: form.email,
              maxLength: 160,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              validator: v.optionalEmail,
              textInputAction: TextInputAction.next,
              onSubmitted: (_) => onSubmit(),
            ),
          ],
        ),
        AppTextField(
          label: l10n.companyCreateAddress,
          controller: form.address,
          maxLines: 3,
          maxLength: 300,
        ),
      ],
    );
  }
}
