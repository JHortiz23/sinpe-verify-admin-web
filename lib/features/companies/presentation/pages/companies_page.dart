import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sinpe_verify_admin_web/application/injector.dart';
import 'package:sinpe_verify_admin_web/application/routes/route_names.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_list_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/value_objects/company_search_query.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/companies_actions.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/companies_card_list.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/companies_filters.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/companies_header.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/companies_skeleton.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/companies_table.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_confirm_dialog.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_empty_state.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_load_error.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_toast.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';

/// Listado de compañías del Super Admin (`/admin/companies`).
///
/// Filtros en la URL: `?status=active|suspended` y `?q=<nombre o ID>`
/// (la búsqueda viene de la barra superior).
///
/// Layout según el ancho del contenido:
/// - ≥ [CompaniesTable.minWidthFull]: tabla con los tres botones.
/// - ≥ [CompaniesTable.minWidthCompact]: tabla con "Ver" + menú "⋯".
/// - Menos: tarjetas (1 a 3 columnas).
class CompaniesPage extends StatefulWidget {
  const CompaniesPage({super.key, this.status, this.query = ''});

  /// Nulo = todas.
  final CompanyStatus? status;
  final String query;

  @override
  State<CompaniesPage> createState() => _CompaniesPageState();
}

class _CompaniesPageState extends State<CompaniesPage> {
  CompanyListEntity? _list;
  bool _isLoading = true;
  bool _hasError = false;
  final Set<String> _busyIds = {};

  /// Evita que una respuesta vieja pise a una más nueva al cambiar filtros rápido.
  int _requestId = 0;

  CompanySearchQuery get _query => CompanySearchQuery(widget.query);

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant CompaniesPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.status != widget.status || oldWidget.query != widget.query) {
      _load();
    }
  }

  Future<void> _load() async {
    final requestId = ++_requestId;
    setState(() {
      _isLoading = true;
      _hasError = false;
    });
    try {
      final list = await Injector.getCompaniesUseCase(
        status: widget.status,
        query: _query,
      );
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _list = list;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
    }
  }

  // ** Navegación ** //

  void _goWith({CompanyStatus? status, String? query}) {
    context.goNamed(
      RouteNames.adminCompanies,
      queryParameters: {
        if (status != null) RoutePaths.statusQuery: status.dbValue,
        if (query != null && query.isNotEmpty) RoutePaths.searchQuery: query,
      },
    );
  }

  void _onStatusChanged(CompanyStatus? status) =>
      _goWith(status: status, query: _query.value);

  void _onClearQuery() => _goWith(status: widget.status);

  void _onCreate() => context.goNamed(RouteNames.adminCompanyCreate);

  void _onView(CompanyEntity company) => context.goNamed(
    RouteNames.adminCompanyDetail,
    pathParameters: {RoutePaths.companyIdParam: company.id},
  );

  // ** Acciones con confirmación ** //

  Future<void> _onToggleStatus(CompanyEntity company) async {
    final l10n = AppLocalizations.of(context);
    final suspend = company.isActive;

    final confirmed = await AppConfirmDialog.show(
      context,
      title: suspend
          ? l10n.companiesSuspendTitle(company.name)
          : l10n.companiesReactivateTitle(company.name),
      body: suspend
          ? l10n.companiesSuspendBody(company.usersCount, company.name)
          : l10n.companiesReactivateBody(company.usersCount),
      confirmLabel: suspend
          ? l10n.companiesSuspendConfirm
          : l10n.companiesReactivateConfirm,
      cancelLabel: l10n.commonCancel,
      destructive: suspend,
    );
    if (!confirmed || !mounted) return;

    await _runAction(company, () async {
      await Injector.changeCompanyStatusUseCase(company);
      if (!mounted) return;
      AppToast.show(
        context,
        suspend
            ? l10n.companiesSuspended(company.name)
            : l10n.companiesReactivated(company.name),
        kind: suspend ? AppToastKind.warning : AppToastKind.success,
      );
      await _load();
    });
  }

  Future<void> _onRevokeAccess(CompanyEntity company) async {
    final l10n = AppLocalizations.of(context);

    final confirmed = await AppConfirmDialog.show(
      context,
      title: l10n.companiesRevokeTitle(company.name),
      body: l10n.companiesRevokeBody(company.usersCount, company.name),
      confirmLabel: l10n.companiesRevokeConfirm,
      cancelLabel: l10n.commonCancel,
      destructive: true,
    );
    if (!confirmed || !mounted) return;

    await _runAction(company, () async {
      final signedOut = await Injector.revokeCompanyAccessUseCase(company.id);
      if (!mounted) return;
      AppToast.show(context, l10n.companiesRevoked(signedOut, company.name));
    });
  }

  Future<void> _runAction(
    CompanyEntity company,
    Future<void> Function() run,
  ) async {
    setState(() => _busyIds.add(company.id));
    try {
      await run();
    } catch (_) {
      if (!mounted) return;
      AppToast.show(
        context,
        AppLocalizations.of(context).companiesActionError,
        kind: AppToastKind.error,
      );
    } finally {
      if (mounted) setState(() => _busyIds.remove(company.id));
    }
  }

  // ** UI ** //

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isMobile = context.isMobile;
    final list = _list;
    final now = DateTime.now();
    final handlers = CompanyActionHandlers(
      onView: _onView,
      onToggleStatus: _onToggleStatus,
      onRevokeAccess: _onRevokeAccess,
    );

    final Widget content;
    if (_hasError) {
      content = AppLoadError(
        message: l10n.companiesLoadError,
        retryLabel: l10n.commonRetry,
        onRetry: _load,
      );
    } else if (list == null) {
      content = const CompaniesSkeleton();
    } else if (list.items.isEmpty) {
      content = AppCard(child: AppEmptyState(message: l10n.companiesEmpty));
    } else {
      content = LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          if (width >= CompaniesTable.minWidthCompact) {
            return CompaniesTable(
              items: list.items,
              now: now,
              handlers: handlers,
              busyIds: _busyIds,
              compactActions: width < CompaniesTable.minWidthFull,
            );
          }
          return CompaniesCardList(
            items: list.items,
            now: now,
            handlers: handlers,
            busyIds: _busyIds,
          );
        },
      );
    }

    return SingleChildScrollView(
      padding: isMobile
          ? const EdgeInsets.fromLTRB(14, 16, 14, 24)
          : const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: isMobile ? 16 : 20,
        children: [
          CompaniesHeader(
            totalCount: list?.totalCount,
            activeCount: list?.activeCount,
            onCreate: _onCreate,
          ),
          CompaniesFilters(
            status: widget.status,
            query: _query,
            onStatusChanged: _onStatusChanged,
            onClearQuery: _onClearQuery,
          ),
          // Al cambiar filtros se mantiene la lista anterior, atenuada,
          // hasta que llega la nueva (sin parpadeo de esqueleto).
          AnimatedOpacity(
            duration: const Duration(milliseconds: 150),
            opacity: _isLoading && list != null ? 0.5 : 1,
            child: content,
          ),
        ],
      ),
    );
  }
}
