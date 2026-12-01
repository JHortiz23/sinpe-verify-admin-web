import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/entities/bank_connection_status.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/phone_number.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_detail_entity.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/labels/app_labels.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/buttons/app_secondary_button.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_bank_status.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_status_dot.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';

/// Pestaña Conexiones bancarias: un renglón por local con SINPE, correo,
/// banco y estado. El Super Admin no cambia el correo; puede avisar al
/// comercio que lo reconecte.
class CompanyDetailBankTab extends StatelessWidget {
  const CompanyDetailBankTab({
    super.key,
    required this.detail,
    required this.now,
    required this.isBusy,
    required this.onAskReconnect,
  });

  final CompanyDetailEntity detail;
  final DateTime now;
  final bool isBusy;
  final VoidCallback onAskReconnect;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locations = detail.locations;

    return AppCard(
      padding: EdgeInsets.all(context.isMobile ? 16 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 4,
            children: [
              Semantics(
                header: true,
                child: Text(l10n.companyDetailBankTitle, style: AppText.h2),
              ),
              Text(
                l10n.companyDetailBankLimit(
                  locations.length,
                  detail.maxLocations,
                  AppLabels.licensePlan(l10n, detail.company.licensePlan),
                ),
                style: AppText.body2.copyWith(
                  fontSize: 13,
                  color: AppTheme.textSubtle,
                ),
              ),
            ],
          ),
          if (locations.isEmpty)
            Text(
              l10n.companyDetailBankNoLocations,
              style: AppText.body2.copyWith(color: AppTheme.textSubtle),
            )
          else
            for (final location in locations)
              _LocationRow(location: location, now: now),
          Text(
            l10n.companyDetailBankHint,
            style: AppText.caption.copyWith(color: AppTheme.textSubtle),
          ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: AppSecondaryButton(
              label: l10n.companyDetailBankAskReconnect,
              icon: LucideIcons.bellRing,
              // Solo tiene sentido si algún local no está conectado.
              onPressed: isBusy || !detail.hasBankIssues
                  ? null
                  : onAskReconnect,
            ),
          ),
        ],
      ),
    );
  }
}

class _LocationRow extends StatelessWidget {
  const _LocationRow({required this.location, required this.now});

  final CompanyLocationEntity location;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final sinpe = location.sinpeNumber;
    final line = [
      if (sinpe != null && PhoneNumber.isValid(sinpe))
        'SINPE ${PhoneNumber(sinpe).formatted}',
      location.bankEmail ?? l10n.companyDetailBankNoEmail,
      ?location.bankName,
    ].join(' · ');

    final statusLabel = AppLabels.bankStatus(l10n, location.bankStatus);
    final status =
        location.bankStatus == BankConnectionStatus.notConnected ||
            location.lastSyncAt == null
        ? statusLabel
        : l10n.companyDetailBankSynced(
            statusLabel,
            AppLabels.relativeTimeInline(
              l10n,
              location.lastSyncAt!,
              now,
              locale,
            ),
          );

    final info = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: AppStatusDot(
            color: AppBankStatus.colorFor(location.bankStatus),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              Text(
                location.name,
                style: AppText.body2.copyWith(fontWeight: FontWeight.w600),
              ),
              Text(
                line,
                style: AppText.body2.copyWith(
                  fontSize: 13,
                  color: AppTheme.textSubtle,
                ),
              ),
            ],
          ),
        ),
      ],
    );
    final statusText = Text(
      status,
      style: AppText.body2.copyWith(fontSize: 13),
    );

    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppTheme.border)),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 12),
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth < 520) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 6,
                children: [
                  info,
                  Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: statusText,
                  ),
                ],
              );
            }
            return Row(
              spacing: 12,
              children: [
                Expanded(child: info),
                statusText,
              ],
            );
          },
        ),
      ),
    );
  }
}
