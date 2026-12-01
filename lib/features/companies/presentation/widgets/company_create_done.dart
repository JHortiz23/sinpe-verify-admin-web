import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/created_company_entity.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/buttons/app_secondary_button.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_credentials_panel.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_notice.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';

/// Pantalla final del asistente: la compañía quedó creada y estas son las
/// credenciales temporales del administrador (se muestran una sola vez).
class CompanyCreateDone extends StatelessWidget {
  const CompanyCreateDone({
    super.key,
    required this.created,
    required this.onCopy,
    required this.onCreateAnother,
    required this.onViewCompany,
  });

  final CreatedCompanyEntity created;
  final VoidCallback onCopy;
  final VoidCallback onCreateAnother;
  final VoidCallback onViewCompany;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isMobile = context.isMobile;

    return AppCard(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          Row(
            spacing: 14,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: AppTheme.successBg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  LucideIcons.check,
                  size: 24,
                  color: AppTheme.successFg,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    Semantics(
                      header: true,
                      liveRegion: true,
                      child: Text(
                        l10n.companyCreateDoneTitle(created.companyName),
                        style: AppText.h2,
                      ),
                    ),
                    Text(
                      l10n.companyCreateDoneSubtitle,
                      style: AppText.body2.copyWith(color: AppTheme.textSubtle),
                    ),
                  ],
                ),
              ),
            ],
          ),
          AppCredentialsPanel(
            items: [
              AppCredentialItem(
                label: l10n.companyCreateDoneAdmin,
                value: created.adminFullName,
              ),
              AppCredentialItem(
                label: l10n.companyCreateDoneUsername,
                value: created.adminUsername,
                emphasize: true,
              ),
              AppCredentialItem(
                label: l10n.companyCreateDonePassword,
                value: created.temporaryPassword,
                emphasize: true,
              ),
            ],
          ),
          AppNotice(
            icon: LucideIcons.lock,
            tone: AppNoticeTone.warning,
            message: l10n.companyCreateDoneNote,
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              AppSecondaryButton(
                label: l10n.companyCreateDoneCopy,
                icon: LucideIcons.copy,
                onPressed: onCopy,
              ),
              AppSecondaryButton(
                label: l10n.companyCreateDoneAnother,
                onPressed: onCreateAnother,
              ),
              FilledButton(
                onPressed: onViewCompany,
                style: FilledButton.styleFrom(
                  minimumSize: const Size(0, 44),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                ),
                child: Text(l10n.companyCreateDoneViewCompany),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
