import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/value_objects/company_search_query.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/inputs/app_filter_chips.dart';

/// Filtro por estado (Todas / Activas / Suspendidas) y, si hay una búsqueda
/// desde la barra superior, una etiqueta para quitarla.
class CompaniesFilters extends StatelessWidget {
  const CompaniesFilters({
    super.key,
    required this.status,
    required this.query,
    required this.onStatusChanged,
    required this.onClearQuery,
  });

  /// Nulo = todas.
  final CompanyStatus? status;
  final CompanySearchQuery query;
  final ValueChanged<CompanyStatus?> onStatusChanged;
  final VoidCallback onClearQuery;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Wrap(
      spacing: 12,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        AppFilterChips<CompanyStatus?>(
          semanticLabel: l10n.companiesFilterLabel,
          selected: status,
          onSelected: onStatusChanged,
          options: [
            AppFilterChipOption(value: null, label: l10n.companiesFilterAll),
            AppFilterChipOption(
              value: CompanyStatus.active,
              label: l10n.companiesFilterActive,
            ),
            AppFilterChipOption(
              value: CompanyStatus.suspended,
              label: l10n.companiesFilterSuspended,
            ),
          ],
        ),
        if (!query.isEmpty)
          InputChip(
            label: Text(l10n.companiesSearchChip(query.value)),
            labelStyle: AppText.body2.copyWith(
              fontSize: 13,
              color: AppTheme.menuActiveText,
              fontWeight: FontWeight.w500,
            ),
            backgroundColor: AppTheme.menuActiveBg,
            side: BorderSide.none,
            shape: const StadiumBorder(),
            deleteIcon: const Icon(LucideIcons.x, size: 14),
            deleteIconColor: AppTheme.menuActiveText,
            deleteButtonTooltipMessage: l10n.commonClearSearch,
            onDeleted: onClearQuery,
          ),
      ],
    );
  }
}
