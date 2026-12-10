import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/features/licenses/domain/entities/license_entity.dart';
import 'package:sinpe_verify_admin_web/features/licenses/presentation/widgets/licenses_cells.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/labels/app_labels.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';

/// Tabla de licencias para pantallas anchas. Las que vencen en 30 días o
/// menos llevan la fila en ámbar suave.
class LicensesTable extends StatelessWidget {
  const LicensesTable({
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

  /// Ancho mínimo del contenido para la tabla; por debajo, tarjetas.
  static const double minWidth = 1120;

  /// Anchos fijos; la compañía toma el resto.
  static const List<double?> _widths = [
    null,
    80,
    140,
    100,
    104,
    140,
    64,
    60,
    180,
  ];

  static Widget _row(List<Widget> cells) => Row(
    spacing: 12,
    children: [
      for (var i = 0; i < cells.length; i++)
        if (_widths[i] == null)
          Expanded(child: cells[i])
        else
          SizedBox(width: _widths[i], child: cells[i]),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            constraints: const BoxConstraints(minHeight: 40),
            color: AppTheme.bg,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _row([
              for (final label in [
                l10n.licensesColumnCompany,
                l10n.licensesColumnPlan,
                l10n.licensesColumnStatus,
                l10n.licensesColumnStart,
                l10n.licensesColumnEnd,
                l10n.licensesColumnRemaining,
                l10n.licensesColumnUsers,
                l10n.licensesColumnLocations,
                l10n.licensesColumnActions,
              ])
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.caption.copyWith(
                    color: AppTheme.textSubtle,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ]),
          ),
          for (final license in licenses) ...[
            const Divider(height: 1),
            _LicenseRow(
              license: license,
              now: now,
              handlers: handlers,
              isBusy: busyIds.contains(license.companyId),
            ),
          ],
        ],
      ),
    );
  }
}

class _LicenseRow extends StatefulWidget {
  const _LicenseRow({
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
  State<_LicenseRow> createState() => _LicenseRowState();
}

class _LicenseRowState extends State<_LicenseRow> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final license = widget.license;
    final now = widget.now;
    final highlighted = license.expiresSoon(now);
    final text = AppText.body2.copyWith(color: AppTheme.text);
    final muted = AppText.body2.copyWith(color: AppTheme.textSubtle);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        color: highlighted
            ? AppTheme.warningSurface
            : _hovered
            ? AppTheme.rowHover
            : AppTheme.surface,
        constraints: const BoxConstraints(minHeight: 54),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: LicensesTable._row([
          LicenseCompanyName(
            name: license.companyName,
            onTap: () => widget.handlers.onOpenCompany(license),
          ),
          Text(AppLabels.licensePlan(l10n, license.plan), style: text),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: LicenseStatusPill(license: license, now: now),
          ),
          Text(
            AppLabels.shortDate(license.startsAt, now, locale),
            style: muted,
          ),
          Text(AppLabels.shortDate(license.endsAt, now, locale), style: muted),
          LicenseRemainingText(license: license, now: now),
          Text('${license.maxUsers}', style: text),
          Text('${license.maxLocations}', style: text),
          LicenseActions(
            license: license,
            handlers: widget.handlers,
            isBusy: widget.isBusy,
          ),
        ]),
      ),
    );
  }
}
