import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/companies_actions.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/companies_cells.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';

/// Tabla de compañías para pantallas anchas.
///
/// Con [compactActions] la columna de acciones muestra "Ver" + "⋯" para que
/// la tabla quepa en laptops; en pantallas muy anchas van los tres botones.
class CompaniesTable extends StatelessWidget {
  const CompaniesTable({
    super.key,
    required this.items,
    required this.now,
    required this.handlers,
    required this.busyIds,
    this.compactActions = false,
  });

  final List<CompanyEntity> items;
  final DateTime now;
  final CompanyActionHandlers handlers;
  final Set<String> busyIds;
  final bool compactActions;

  /// Ancho mínimo del contenido para mostrar la tabla con acciones compactas
  /// o completas. Por debajo, la página usa tarjetas.
  static const double minWidthCompact = 1100;
  static const double minWidthFull = 1360;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final columns = _Columns(compactActions: compactActions);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Encabezado
          Container(
            constraints: const BoxConstraints(minHeight: 40),
            color: AppTheme.bg,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: columns.row([
              _HeaderText(l10n.companiesColumnCompany),
              _HeaderText(l10n.companiesColumnId),
              _HeaderText(l10n.companiesColumnStatus),
              _HeaderText(l10n.companiesColumnLicense),
              _HeaderText(l10n.companiesColumnExpires),
              _HeaderText(l10n.companiesColumnUsers),
              _HeaderText(l10n.companiesColumnBank),
              _HeaderText(l10n.companiesColumnActivity),
              _HeaderText(l10n.companiesColumnActions),
            ]),
          ),
          for (final company in items) ...[
            const Divider(height: 1),
            _CompanyRow(
              company: company,
              now: now,
              columns: columns,
              handlers: handlers,
              isBusy: busyIds.contains(company.id),
            ),
          ],
        ],
      ),
    );
  }
}

/// Anchos de columna: compañía y conexión bancaria se reparten el espacio
/// libre; el resto tiene ancho fijo.
class _Columns {
  const _Columns({required this.compactActions});

  final bool compactActions;

  static const double _gap = 12;

  Widget row(List<Widget> cells) {
    final widths = <double?>[
      null, // Compañía (flex)
      76, // ID
      100, // Estado
      140, // Licencia
      100, // Vence
      64, // Usuarios
      null, // Conexión bancaria (flex)
      96, // Actividad
      // Acciones: con margen para idiomas con textos más largos ("View");
      // si aun así no cabe, CompanyActions pasa botones a otra línea.
      compactActions ? 124 : 360,
    ];
    const flexes = {0: 1, 6: 1};

    return Row(
      spacing: _gap,
      children: [
        for (var i = 0; i < cells.length; i++)
          if (widths[i] == null)
            Expanded(flex: flexes[i]!, child: cells[i])
          else
            SizedBox(width: widths[i], child: cells[i]),
      ],
    );
  }
}

class _HeaderText extends StatelessWidget {
  const _HeaderText(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: AppText.caption.copyWith(
        color: AppTheme.textSubtle,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _CompanyRow extends StatefulWidget {
  const _CompanyRow({
    required this.company,
    required this.now,
    required this.columns,
    required this.handlers,
    required this.isBusy,
  });

  final CompanyEntity company;
  final DateTime now;
  final _Columns columns;
  final CompanyActionHandlers handlers;
  final bool isBusy;

  @override
  State<_CompanyRow> createState() => _CompanyRowState();
}

class _CompanyRowState extends State<_CompanyRow> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final company = widget.company;
    final textStyle = AppText.body2.copyWith(color: AppTheme.text);
    final mutedStyle = AppText.body2.copyWith(color: AppTheme.textSubtle);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        color: _hovered ? AppTheme.rowHover : AppTheme.surface,
        constraints: const BoxConstraints(minHeight: 56),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: widget.columns.row([
          _CompanyName(
            company: company,
            onTap: () => widget.handlers.onView(company),
          ),
          Text(company.code, style: companyCodeStyle()),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: CompanyStatusPill(status: company.status),
          ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: CompanyLicensePill(company: company, now: widget.now),
          ),
          Text(
            CompanyCellText.expires(company, widget.now, locale),
            style: textStyle,
          ),
          Text('${company.usersCount}', style: textStyle),
          CompanyBankStatus(company: company),
          Text(
            CompanyCellText.activity(l10n, company, widget.now, locale),
            style: mutedStyle,
          ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: CompanyActions(
              company: company,
              handlers: widget.handlers,
              compact: widget.columns.compactActions,
              isBusy: widget.isBusy,
            ),
          ),
        ]),
      ),
    );
  }
}

/// Nombre de la compañía: tocable, abre el detalle.
class _CompanyName extends StatefulWidget {
  const _CompanyName({required this.company, required this.onTap});

  final CompanyEntity company;
  final VoidCallback onTap;

  @override
  State<_CompanyName> createState() => _CompanyNameState();
}

class _CompanyNameState extends State<_CompanyName> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: Text(
            widget.company.name,
            style: AppText.body2.copyWith(
              fontWeight: FontWeight.w600,
              color: _hovered ? AppTheme.primary : AppTheme.text,
            ),
          ),
        ),
      ),
    );
  }
}
