import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/injector.dart';
import 'package:sinpe_verify_admin_web/application/routes/route_names.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/utils/formatters.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/features/licenses/domain/entities/license_entity.dart';
import 'package:sinpe_verify_admin_web/features/licenses/presentation/widgets/licenses_card_list.dart';
import 'package:sinpe_verify_admin_web/features/licenses/presentation/widgets/licenses_cells.dart';
import 'package:sinpe_verify_admin_web/features/licenses/presentation/widgets/licenses_table.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/labels/app_labels.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_confirm_dialog.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_empty_state.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_load_error.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_toast.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/loading/app_list_skeleton.dart';

/// Licencias de todas las compañías (`/admin/licenses`), ordenadas por
/// vencimiento. Las que vencen en 30 días o menos se resaltan.
///
/// "Renovar" suma 12 meses (con confirmación); "Editar" abre el detalle de
/// la compañía en la pestaña Licencia (tipo, vencimiento, límites, cancelar).
/// Layout: tabla si el contenido es ancho; si no, tarjetas.
class LicensesPage extends StatefulWidget {
  const LicensesPage({super.key});

  @override
  State<LicensesPage> createState() => _LicensesPageState();
}

class _LicensesPageState extends State<LicensesPage> {
  List<LicenseEntity>? _licenses;
  bool _isLoading = true;
  bool _hasError = false;
  final Set<String> _busyIds = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });
    try {
      final licenses = await Injector.getLicensesUseCase();
      if (!mounted) return;
      setState(() {
        _licenses = licenses;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
    }
  }

  void _openCompany(LicenseEntity license, {bool licenseTab = false}) =>
      context.goNamed(
        RouteNames.adminCompanyDetail,
        pathParameters: {RoutePaths.companyIdParam: license.companyId},
        queryParameters: {if (licenseTab) RoutePaths.tabQuery: 'license'},
      );

  Future<void> _onRenew(LicenseEntity license) async {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final now = DateTime.now().toUtc();

    // Vencimiento que tendrá, para decirlo en la confirmación.
    final newEnd = license.renewedEndsAt(now);

    final confirmed = await AppConfirmDialog.show(
      context,
      title: l10n.licensesRenewTitle(license.companyName),
      body: l10n.licensesRenewBody(
        AppLabels.licensePlan(l10n, license.plan),
        AppFormatters.mediumDate(newEnd, locale),
      ),
      confirmLabel: l10n.licensesRenewConfirm,
      cancelLabel: l10n.commonCancel,
      icon: LucideIcons.refreshCw,
    );
    if (!confirmed || !mounted) return;

    setState(() => _busyIds.add(license.companyId));
    try {
      final renewedUntil = await Injector.renewLicenseUseCase(
        license.companyId,
      );
      if (!mounted) return;
      AppToast.show(
        context,
        l10n.licensesRenewed(
          license.companyName,
          AppFormatters.mediumDate(renewedUntil, locale),
        ),
      );
      await _load();
    } catch (_) {
      if (mounted) {
        AppToast.show(
          context,
          l10n.licensesActionError,
          kind: AppToastKind.error,
        );
      }
    } finally {
      if (mounted) setState(() => _busyIds.remove(license.companyId));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isMobile = context.isMobile;
    final licenses = _licenses;
    final now = DateTime.now();
    final handlers = LicenseActionHandlers(
      onRenew: _onRenew,
      onEdit: (l) => _openCompany(l, licenseTab: true),
      onOpenCompany: _openCompany,
    );

    final Widget content;
    if (_hasError) {
      content = AppLoadError(
        message: l10n.licensesLoadError,
        retryLabel: l10n.commonRetry,
        onRetry: _load,
      );
    } else if (licenses == null) {
      content = const AppListSkeleton(rows: 6);
    } else if (licenses.isEmpty) {
      content = AppCard(child: AppEmptyState(message: l10n.licensesEmpty));
    } else {
      content = LayoutBuilder(
        builder: (context, constraints) =>
            constraints.maxWidth >= LicensesTable.minWidth
            ? LicensesTable(
                licenses: licenses,
                now: now,
                handlers: handlers,
                busyIds: _busyIds,
              )
            : LicensesCardList(
                licenses: licenses,
                now: now,
                handlers: handlers,
                busyIds: _busyIds,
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
                  l10n.licensesTitle,
                  style: AppText.h1.copyWith(fontSize: isMobile ? 22 : 28),
                ),
              ),
              Text(
                l10n.licensesSubtitle,
                style: AppText.body2.copyWith(color: AppTheme.textSubtle),
              ),
            ],
          ),
          // Al recargar después de renovar se mantiene la lista, atenuada.
          AnimatedOpacity(
            duration: const Duration(milliseconds: 150),
            opacity: _isLoading && licenses != null ? 0.6 : 1,
            child: content,
          ),
        ],
      ),
    );
  }
}
