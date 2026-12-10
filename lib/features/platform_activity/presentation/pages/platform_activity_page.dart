import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sinpe_verify_admin_web/application/injector.dart';
import 'package:sinpe_verify_admin_web/application/routes/route_names.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/entities/platform_activity_entity.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/audit_action.dart';
import 'package:sinpe_verify_admin_web/features/platform_activity/presentation/widgets/platform_activity_table.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/labels/app_labels.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/buttons/app_secondary_button.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_audit_log_list.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_load_error.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_toast.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/inputs/app_filter_chips.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/loading/app_list_skeleton.dart';

/// Auditoría del panel administrativo (`/admin/activity?action=…`):
/// acción, detalle, actor y fecha y hora, filtrable por acción.
///
/// La auditoría crece sin límite, así que se carga por páginas
/// ([_pageSize]) con "Cargar más". Tabla en pantallas anchas; lista en
/// angostas.
class PlatformActivityPage extends StatefulWidget {
  const PlatformActivityPage({super.key, this.action});

  /// Nulo = todas las acciones.
  final AuditAction? action;

  @override
  State<PlatformActivityPage> createState() => _PlatformActivityPageState();
}

class _PlatformActivityPageState extends State<PlatformActivityPage> {
  static const int _pageSize = 25;

  final List<PlatformActivityEntity> _items = [];
  List<AuditAction> _actions = const [];
  int _total = 0;
  bool _loaded = false;
  bool _isLoading = true;
  bool _isLoadingMore = false;
  bool _hasError = false;

  /// Evita que una respuesta vieja pise a una más nueva al cambiar el filtro.
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant PlatformActivityPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.action != widget.action) _load();
  }

  Future<void> _load() async {
    final requestId = ++_requestId;
    setState(() {
      _isLoading = true;
      _hasError = false;
    });
    try {
      final page = await Injector.getPlatformActivityUseCase(
        action: widget.action,
        limit: _pageSize,
      );
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _items
          ..clear()
          ..addAll(page.items);
        _actions = page.availableActions;
        _total = page.total;
        _loaded = true;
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

  Future<void> _loadMore() async {
    final requestId = _requestId;
    setState(() => _isLoadingMore = true);
    try {
      final page = await Injector.getPlatformActivityUseCase(
        action: widget.action,
        offset: _items.length,
        limit: _pageSize,
      );
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _items.addAll(page.items);
        _total = page.total;
      });
    } catch (_) {
      if (mounted) {
        AppToast.show(
          context,
          AppLocalizations.of(context).platformActivityLoadError,
          kind: AppToastKind.error,
        );
      }
    } finally {
      if (mounted) setState(() => _isLoadingMore = false);
    }
  }

  void _onActionSelected(AuditAction? action) => context.goNamed(
    RouteNames.adminActivity,
    queryParameters: {if (action != null) RoutePaths.actionQuery: action.value},
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isMobile = context.isMobile;
    final now = DateTime.now();

    final Widget content;
    if (_hasError && !_loaded) {
      content = AppLoadError(
        message: l10n.platformActivityLoadError,
        retryLabel: l10n.commonRetry,
        onRetry: _load,
      );
    } else if (!_loaded) {
      content = const AppListSkeleton(rows: 7);
    } else {
      content = LayoutBuilder(
        builder: (context, constraints) =>
            _items.isNotEmpty &&
                constraints.maxWidth >= PlatformActivityTable.minWidth
            ? PlatformActivityTable(items: _items, now: now)
            : AppAuditLogList(
                items: _items,
                now: now,
                emptyMessage: l10n.platformActivityEmpty,
              ),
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
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              Semantics(
                header: true,
                child: Text(
                  l10n.platformActivityTitle,
                  style: AppText.h1.copyWith(fontSize: isMobile ? 22 : 28),
                ),
              ),
              Text(
                l10n.platformActivitySubtitle,
                style: AppText.body2.copyWith(color: AppTheme.textSubtle),
              ),
            ],
          ),
          if (_loaded)
            AppFilterChips<AuditAction?>(
              semanticLabel: l10n.platformActivityFilterLabel,
              selected: widget.action,
              onSelected: _onActionSelected,
              options: [
                AppFilterChipOption(
                  value: null,
                  label: l10n.platformActivityFilterAll,
                ),
                for (final action in {..._actions, ?widget.action})
                  AppFilterChipOption(
                    value: action,
                    label: AppLabels.auditAction(l10n, action),
                  ),
              ],
            ),
          // Al cambiar de filtro se mantiene la lista anterior, atenuada.
          AnimatedOpacity(
            duration: const Duration(milliseconds: 150),
            opacity: _isLoading && _loaded ? 0.5 : 1,
            child: content,
          ),
          if (_loaded && _items.length < _total)
            Column(
              spacing: 8,
              children: [
                AppSecondaryButton(
                  label: l10n.platformActivityLoadMore,
                  onPressed: _isLoadingMore ? null : _loadMore,
                ),
                Text(
                  l10n.platformActivityShowing(_items.length, _total),
                  style: AppText.caption.copyWith(color: AppTheme.textSubtle),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
