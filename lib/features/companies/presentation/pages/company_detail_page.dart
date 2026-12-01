import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/injector.dart';
import 'package:sinpe_verify_admin_web/application/routes/route_names.dart';
import 'package:sinpe_verify_admin_web/core/utils/formatters.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_detail_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/errors/companies_failure.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/company_detail_activity_tab.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/company_detail_bank_tab.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/company_detail_header.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/company_detail_license_tab.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/company_detail_skeleton.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/company_detail_summary_tab.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/company_detail_tab.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/company_detail_users_tab.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/company_status_flows.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/buttons/app_link_button.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_credentials_panel.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_confirm_dialog.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_credentials_dialog.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_empty_state.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_load_error.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_toast.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/navigation/app_tab_bar.dart';

/// Detalle de una compañía para el Super Admin
/// (`/admin/companies/:companyId?tab=…`).
///
/// Pestañas: Resumen, Usuarios, Conexiones bancarias, Licencia y Actividad.
/// La pestaña va en la URL para poder enlazarla (ej. desde el dashboard).
class CompanyDetailPage extends StatefulWidget {
  const CompanyDetailPage({
    super.key,
    required this.companyId,
    this.tab = CompanyDetailTab.summary,
  });

  final String companyId;
  final CompanyDetailTab tab;

  @override
  State<CompanyDetailPage> createState() => _CompanyDetailPageState();
}

class _CompanyDetailPageState extends State<CompanyDetailPage> {
  /// Ancho máximo de las pestañas con formulario (como el prototipo).
  static const double _formMaxWidth = 760;

  CompanyDetailEntity? _detail;
  bool _isLoading = true;
  bool _hasError = false;
  bool _notFound = false;

  /// Acción de la compañía en curso (suspender, licencia, aviso…).
  bool _isBusy = false;
  final Set<String> _busyUserIds = {};

  /// Cambia en cada carga para que la pestaña Licencia tome los datos nuevos.
  int _version = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant CompanyDetailPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.companyId != widget.companyId) {
      setState(() => _detail = null);
      _load();
    }
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
      _notFound = false;
    });
    try {
      final detail = await Injector.getCompanyDetailUseCase(widget.companyId);
      if (!mounted) return;
      setState(() {
        _detail = detail;
        _isLoading = false;
        _version++;
      });
    } on CompanyNotFoundFailure {
      if (!mounted) return;
      setState(() {
        _notFound = true;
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

  // ** Navegación ** //

  void _goToTab(CompanyDetailTab tab) => context.goNamed(
    RouteNames.adminCompanyDetail,
    pathParameters: {RoutePaths.companyIdParam: widget.companyId},
    queryParameters: {
      if (tab != CompanyDetailTab.summary) RoutePaths.tabQuery: tab.queryValue,
    },
  );

  void _backToList() => context.goNamed(RouteNames.adminCompanies);

  // ** Acciones de la compañía ** //

  /// Corre una acción con los botones desactivados y recarga si cambió algo.
  Future<void> _run(Future<bool> Function() action) async {
    setState(() => _isBusy = true);
    final changed = await action();
    if (!mounted) return;
    setState(() => _isBusy = false);
    if (changed) await _load();
  }

  /// Llama al caso de uso; si falla, muestra el error. Devuelve si salió bien.
  Future<bool> _attempt(Future<void> Function() call) async {
    try {
      await call();
      return true;
    } catch (_) {
      if (mounted) {
        AppToast.show(
          context,
          AppLocalizations.of(context).companiesActionError,
          kind: AppToastKind.error,
        );
      }
      return false;
    }
  }

  void _onToggleStatus(CompanyDetailEntity d) => _run(
    () => CompanyStatusFlows.toggleStatus(
      context,
      d.company,
      usersCount: d.activeUsersCount,
    ),
  );

  void _onRevokeAccess(CompanyDetailEntity d) => _run(
    () => CompanyStatusFlows.revokeAccess(
      context,
      d.company,
      usersCount: d.activeUsersCount,
    ),
  );

  void _onSaveLicense(CompanyDetailEntity d, CompanyLicenseUpdate update) =>
      _run(() async {
        final l10n = AppLocalizations.of(context);
        final ok = await _attempt(
          () => Injector.updateCompanyLicenseUseCase(d.company.id, update),
        );
        if (ok && mounted) {
          AppToast.show(context, l10n.companyDetailLicenseSaved);
        }
        return ok;
      });

  void _onRenewLicense(CompanyDetailEntity d) => _run(() async {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    DateTime? newEnd;
    final ok = await _attempt(() async {
      newEnd = await Injector.renewCompanyLicenseUseCase(d.company.id);
    });
    if (ok && mounted) {
      AppToast.show(
        context,
        l10n.companyDetailLicenseRenewed(
          d.company.name,
          AppFormatters.mediumDate(newEnd!, locale),
        ),
      );
    }
    return ok;
  });

  void _onCancelLicense(CompanyDetailEntity d) => _run(() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await AppConfirmDialog.show(
      context,
      title: l10n.companyDetailLicenseCancelTitle(d.company.name),
      body: l10n.companyDetailLicenseCancelBody(
        d.activeUsersCount,
        d.company.name,
      ),
      confirmLabel: l10n.companyDetailLicenseCancel,
      cancelLabel: l10n.commonCancel,
      destructive: true,
    );
    if (!confirmed || !mounted) return false;
    final ok = await _attempt(
      () => Injector.cancelCompanyLicenseUseCase(d.company.id),
    );
    if (ok && mounted) {
      AppToast.show(
        context,
        l10n.companyDetailLicenseCancelled(d.company.name),
        kind: AppToastKind.warning,
      );
    }
    return ok;
  });

  void _onAskReconnect(CompanyDetailEntity d) => _run(() async {
    final l10n = AppLocalizations.of(context);
    final ok = await _attempt(
      () => Injector.requestBankReconnectUseCase(d.company.id),
    );
    if (ok && mounted) {
      AppToast.show(context, l10n.companyDetailBankAskSent(d.company.name));
    }
    return ok;
  });

  // ** Acciones de usuarios ** //

  Future<void> _runForUser(
    String userId,
    Future<bool> Function() action,
  ) async {
    setState(() => _busyUserIds.add(userId));
    final changed = await action();
    if (!mounted) return;
    setState(() => _busyUserIds.remove(userId));
    if (changed) await _load();
  }

  void _onResetPassword(CompanyDetailEntity d, CompanyUserEntity user) =>
      _runForUser(user.id, () async {
        final l10n = AppLocalizations.of(context);
        final confirmed = await AppConfirmDialog.show(
          context,
          title: l10n.companyDetailResetTitle(user.fullName),
          body: l10n.companyDetailResetBody(user.firstName),
          confirmLabel: l10n.companyDetailResetConfirm,
          cancelLabel: l10n.commonCancel,
          icon: LucideIcons.keyRound,
        );
        if (!confirmed || !mounted) return false;

        String? password;
        final ok = await _attempt(() async {
          password = await Injector.resetCompanyUserPasswordUseCase(
            d.company.id,
            user.id,
          );
        });
        if (!ok || !mounted) return false;

        await AppCredentialsDialog.show(
          context,
          title: l10n.companyDetailResetDoneTitle,
          body: l10n.companyDetailResetDoneBody(user.fullName),
          items: [
            AppCredentialItem(
              label: l10n.companyCreateDoneUsername,
              value: user.username,
              emphasize: true,
            ),
            AppCredentialItem(
              label: l10n.companyCreateDonePassword,
              value: password!,
              emphasize: true,
            ),
          ],
          note: l10n.companyCreateDoneNote,
          copyLabel: l10n.companyCreateDoneCopy,
          copyText: l10n.companyCreateCredentialsText(user.username, password!),
          copiedMessage: l10n.companyCreateDoneCopied,
          closeLabel: l10n.commonClose,
        );
        return true;
      });

  void _onToggleUserActive(CompanyDetailEntity d, CompanyUserEntity user) =>
      _runForUser(user.id, () async {
        final l10n = AppLocalizations.of(context);
        final activate = !user.isActive;
        final confirmed = await AppConfirmDialog.show(
          context,
          title: activate
              ? l10n.companyDetailActivateTitle(user.fullName)
              : l10n.companyDetailDeactivateTitle(user.fullName),
          body: activate
              ? l10n.companyDetailActivateBody(user.fullName)
              : l10n.companyDetailDeactivateBody(user.fullName, d.company.name),
          confirmLabel: activate
              ? l10n.companyDetailActivate
              : l10n.companyDetailDeactivate,
          cancelLabel: l10n.commonCancel,
          destructive: !activate,
        );
        if (!confirmed || !mounted) return false;

        final ok = await _attempt(
          () => Injector.setCompanyUserActiveUseCase(
            d.company.id,
            user.id,
            active: activate,
          ),
        );
        if (ok && mounted) {
          AppToast.show(
            context,
            activate
                ? l10n.companyDetailUserActivated(user.fullName)
                : l10n.companyDetailUserDeactivated(user.fullName),
          );
        }
        return ok;
      });

  // ** UI ** //

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isMobile = context.isMobile;
    final detail = _detail;
    final now = DateTime.now();

    final List<Widget> content;
    if (_notFound) {
      content = [
        AppCard(
          child: AppEmptyState(
            message: l10n.companyDetailNotFound,
            icon: LucideIcons.searchX,
          ),
        ),
      ];
    } else if (_hasError && detail == null) {
      content = [
        AppLoadError(
          message: l10n.companyDetailLoadError,
          retryLabel: l10n.commonRetry,
          onRetry: _load,
        ),
      ];
    } else if (detail == null) {
      content = const [CompanyDetailSkeleton()];
    } else {
      content = [
        CompanyDetailHeader(
          detail: detail,
          now: now,
          isBusy: _isBusy,
          onRevokeAccess: () => _onRevokeAccess(detail),
          onToggleStatus: () => _onToggleStatus(detail),
        ),
        AppTabBar<CompanyDetailTab>(
          selected: widget.tab,
          onSelected: _goToTab,
          tabs: [
            for (final tab in CompanyDetailTab.values)
              AppTabItem(
                value: tab,
                label: tab.label(l10n),
                count: tab == CompanyDetailTab.users
                    ? detail.users.length
                    : null,
              ),
          ],
        ),
        // Al recargar después de una acción se mantiene el contenido, atenuado.
        AnimatedOpacity(
          duration: const Duration(milliseconds: 150),
          opacity: _isLoading ? 0.6 : 1,
          child: _tabContent(detail, now),
        ),
      ];
    }

    return SingleChildScrollView(
      padding: isMobile
          ? const EdgeInsets.fromLTRB(14, 12, 14, 24)
          : const EdgeInsets.fromLTRB(24, 16, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: isMobile ? 16 : 20,
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: AppLinkButton(
              label: l10n.companyDetailBack,
              back: true,
              onPressed: _backToList,
            ),
          ),
          ...content,
        ],
      ),
    );
  }

  Widget _tabContent(CompanyDetailEntity detail, DateTime now) {
    Widget limited(Widget child) => Align(
      alignment: AlignmentDirectional.centerStart,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _formMaxWidth),
        child: child,
      ),
    );

    return switch (widget.tab) {
      CompanyDetailTab.summary => CompanyDetailSummaryTab(
        detail: detail,
        now: now,
      ),
      CompanyDetailTab.users => CompanyDetailUsersTab(
        users: detail.users,
        now: now,
        busyUserIds: _busyUserIds,
        onResetPassword: (u) => _onResetPassword(detail, u),
        onToggleActive: (u) => _onToggleUserActive(detail, u),
      ),
      CompanyDetailTab.bankConnections => limited(
        CompanyDetailBankTab(
          detail: detail,
          now: now,
          isBusy: _isBusy,
          onAskReconnect: () => _onAskReconnect(detail),
        ),
      ),
      CompanyDetailTab.license => limited(
        CompanyDetailLicenseTab(
          key: ValueKey(_version),
          detail: detail,
          isBusy: _isBusy,
          onSave: (update) => _onSaveLicense(detail, update),
          onRenew: () => _onRenewLicense(detail),
          onCancel: () => _onCancelLicense(detail),
        ),
      ),
      CompanyDetailTab.activity => CompanyDetailActivityTab(
        activity: detail.activity,
        now: now,
      ),
    };
  }
}
