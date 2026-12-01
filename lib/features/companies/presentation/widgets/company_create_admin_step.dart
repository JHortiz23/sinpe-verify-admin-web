import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/company_create_form.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_notice.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/inputs/app_text_field.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_responsive_grid.dart';

/// Paso 3 · Administrador inicial: nombre, correo y usuario. El usuario se
/// sugiere con el primer nombre hasta que se edite a mano.
class CompanyCreateAdminStep extends StatelessWidget {
  const CompanyCreateAdminStep({
    super.key,
    required this.form,
    required this.onSubmit,
  });

  final CompanyCreateForm form;

  /// Enter en un campo = "Crear compañía".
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
              label: l10n.companyCreateAdminName,
              hintText: l10n.companyCreateAdminNameHint,
              controller: form.adminName,
              isRequired: true,
              maxLength: 120,
              autofillHints: const [AutofillHints.name],
              validator: v.required,
              onChanged: form.onAdminNameChanged,
              textInputAction: TextInputAction.next,
              onSubmitted: (_) => onSubmit(),
            ),
            AppTextField(
              label: l10n.companyCreateAdminEmail,
              hintText: l10n.companyCreateAdminEmailHint,
              controller: form.adminEmail,
              isRequired: true,
              maxLength: 160,
              keyboardType: TextInputType.emailAddress,
              validator: v.email,
              textInputAction: TextInputAction.next,
              onSubmitted: (_) => onSubmit(),
            ),
            AppTextField(
              label: l10n.companyCreateAdminUsername,
              hintText: l10n.companyCreateAdminUsernameHint,
              controller: form.adminUsername,
              isRequired: true,
              maxLength: 40,
              inputFormatters: CompanyCreateFormatters.username,
              validator: v.username,
              onChanged: (_) => form.usernameEdited = true,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => onSubmit(),
            ),
          ],
        ),
        AppNotice(
          icon: LucideIcons.keyRound,
          message: l10n.companyCreateAdminNote,
        ),
      ],
    );
  }
}
