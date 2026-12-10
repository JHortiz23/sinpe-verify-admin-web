import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/injector.dart';
import 'package:sinpe_verify_admin_web/application/routes/route_names.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/entities/platform_user_entity.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/errors/platform_users_failure.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/presentation/widgets/platform_users_actions.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/presentation/widgets/platform_users_card_list.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/presentation/widgets/platform_users_form_sheet.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/presentation/widgets/platform_users_header.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/presentation/widgets/platform_users_role_tab.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/presentation/widgets/platform_users_table.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_credentials_panel.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_confirm_dialog.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_credentials_dialog.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_empty_state.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_load_error.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_toast.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/inputs/app_search_field.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_side_sheet.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/loading/app_list_skeleton.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/navigation/app_tab_bar.dart';

/// Administradores y empleados de todas las compañías (`/admin/users`).
///
/// Filtros en la URL: `?role=admin|employee` (pestaña) y `?q=` (búsqueda).
/// Crear y editar se hacen en un panel lateral; las acciones destructivas
/// piden confirmación. Layout de la lista como `CompaniesPage`: tabla
/// completa → tabla con "⋯" → tarjetas, según el ancho del contenido.
class PlatformUsersPage extends StatefulWidget {
  const PlatformUsersPage({
    super.key,
    this.tab = PlatformUsersRoleTab.admins,
    this.query = '',
  });

  final PlatformUsersRoleTab tab;
  final String query;

  @override
  State<PlatformUsersPage> createState() => _PlatformUsersPageState();
}

class _PlatformUsersPageState extends State<PlatformUsersPage> {
  PlatformUserListEntity? _list;
  bool _isLoading = true;
  bool _hasError = false;
  final Set<String> _busyIds = {};
  List<CompanyOptionEntity>? _companies;

  late final TextEditingController _search = TextEditingController(
    text: widget.query,
  );
  Timer? _searchDebounce;

  /// Evita que una respuesta vieja pise a una más nueva.
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant PlatformUsersPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.tab != widget.tab || oldWidget.query != widget.query) {
      if (_search.text != widget.query) _search.text = widget.query;
      _load();
    }
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final requestId = ++_requestId;
    setState(() {
      _isLoading = true;
      _hasError = false;
    });
    try {
      final list = await Injector.getPlatformUsersUseCase(
        role: widget.tab.role,
        query: widget.query,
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

  // ** Navegación / filtros ** //

  void _goWith({required PlatformUsersRoleTab tab, required String query}) {
    context.goNamed(
      RouteNames.adminUsers,
      queryParameters: {
        if (tab != PlatformUsersRoleTab.admins)
          RoutePaths.roleQuery: tab.queryValue,
        if (query.trim().isNotEmpty) RoutePaths.searchQuery: query.trim(),
      },
    );
  }

  void _onSearchChanged(String text) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(
      const Duration(milliseconds: 350),
      () => _goWith(tab: widget.tab, query: text),
    );
  }

  void _openCompany(PlatformUserEntity user) => context.goNamed(
    RouteNames.adminCompanyDetail,
    pathParameters: {RoutePaths.companyIdParam: user.companyId},
    queryParameters: {RoutePaths.tabQuery: 'users'},
  );

  // ** Crear / editar ** //

  Future<void> _openSheet({PlatformUserEntity? user}) async {
    final l10n = AppLocalizations.of(context);
    try {
      _companies ??= await Injector.getCompanyOptionsUseCase();
    } catch (_) {
      if (mounted) _showError();
      return;
    }
    if (!mounted) return;

    final result = await AppSideSheet.show<PlatformUserSheetResult>(
      context,
      barrierLabel: l10n.commonClose,
      builder: (_) => PlatformUsersFormSheet(
        companies: _companies!,
        user: user,
        initialRole: widget.tab.role,
      ),
    );
    if (!mounted || result == null) return;

    switch (result) {
      case PlatformUserCreated():
        await _showCredentials(
          title: l10n.platformUsersCreatedTitle,
          fullName: result.fullName,
          username: result.username,
          password: result.temporaryPassword,
        );
      case PlatformUserSaved():
        AppToast.show(context, l10n.platformUsersSaved);
    }
    await _load();
  }

  Future<void> _showCredentials({
    required String title,
    required String fullName,
    required String username,
    required String password,
  }) {
    final l10n = AppLocalizations.of(context);
    return AppCredentialsDialog.show(
      context,
      title: title,
      body: l10n.commonCredentialsDeliverTo(fullName),
      items: [
        AppCredentialItem(
          label: l10n.commonCredentialsUsername,
          value: username,
          emphasize: true,
        ),
        AppCredentialItem(
          label: l10n.commonCredentialsPassword,
          value: password,
          emphasize: true,
        ),
      ],
      note: l10n.commonCredentialsNote,
      copyLabel: l10n.commonCredentialsCopy,
      copyText: l10n.commonCredentialsText(username, password),
      copiedMessage: l10n.commonCredentialsCopied,
      closeLabel: l10n.commonClose,
    );
  }

  // ** Acciones con confirmación ** //

  /// Desactiva los botones del usuario mientras dura la acción y recarga si
  /// cambió algo.
  Future<void> _run(
    PlatformUserEntity user,
    Future<bool> Function() action,
  ) async {
    setState(() => _busyIds.add(user.id));
    final changed = await action();
    if (!mounted) return;
    setState(() => _busyIds.remove(user.id));
    if (changed) await _load();
  }

  void _showError([PlatformUsersFailure? failure]) {
    final l10n = AppLocalizations.of(context);
    AppToast.show(
      context,
      failure is PlatformUserLimitReachedFailure
          ? l10n.platformUsersErrorUserLimit(failure.maxUsers)
          : l10n.platformUsersActionError,
      kind: AppToastKind.error,
    );
  }

  /// Llama al caso de uso; si falla, avisa. Devuelve si salió bien.
  Future<bool> _attempt(Future<void> Function() call) async {
    try {
      await call();
      return true;
    } on PlatformUsersFailure catch (failure) {
      if (mounted) _showError(failure);
      return false;
    }
  }

  void _onResetPassword(PlatformUserEntity user) => _run(user, () async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await AppConfirmDialog.show(
      context,
      title: l10n.platformUsersResetTitle(user.fullName),
      body: l10n.platformUsersResetBody(user.firstName),
      confirmLabel: l10n.platformUsersResetConfirm,
      cancelLabel: l10n.commonCancel,
      icon: LucideIcons.keyRound,
    );
    if (!confirmed || !mounted) return false;

    String? password;
    final ok = await _attempt(() async {
      password = await Injector.resetPlatformUserPasswordUseCase(user.id);
    });
    if (!ok || !mounted) return false;
    await _showCredentials(
      title: l10n.platformUsersResetDoneTitle,
      fullName: user.fullName,
      username: user.username,
      password: password!,
    );
    return true;
  });

  void _onRevokeSessions(PlatformUserEntity user) => _run(user, () async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await AppConfirmDialog.show(
      context,
      title: l10n.platformUsersRevokeTitle(user.fullName),
      body: l10n.platformUsersRevokeBody(user.fullName),
      confirmLabel: l10n.platformUsersRevokeConfirm,
      cancelLabel: l10n.commonCancel,
      destructive: true,
    );
    if (!confirmed || !mounted) return false;
    final ok = await _attempt(
      () => Injector.revokePlatformUserSessionsUseCase(user.id),
    );
    if (ok && mounted) {
      AppToast.show(context, l10n.platformUsersRevoked(user.fullName));
    }
    // No cambia nada visible en la lista: no hace falta recargar.
    return false;
  });

  void _onToggleActive(PlatformUserEntity user) => _run(user, () async {
    final l10n = AppLocalizations.of(context);
    final activate = !user.isActive;
    final confirmed = await AppConfirmDialog.show(
      context,
      title: activate
          ? l10n.platformUsersActivateTitle(user.fullName)
          : l10n.platformUsersDeactivateTitle(user.fullName),
      body: activate
          ? l10n.platformUsersActivateBody(user.fullName)
          : l10n.platformUsersDeactivateBody(user.fullName, user.companyName),
      confirmLabel: activate
          ? l10n.platformUsersActionActivate
          : l10n.platformUsersActionDeactivate,
      cancelLabel: l10n.commonCancel,
      destructive: !activate,
    );
    if (!confirmed || !mounted) return false;
    final ok = await _attempt(
      () => Injector.setPlatformUserActiveUseCase(user.id, active: activate),
    );
    if (ok && mounted) {
      AppToast.show(
        context,
        activate
            ? l10n.platformUsersActivated(user.fullName)
            : l10n.platformUsersDeactivated(user.fullName),
      );
    }
    return ok;
  });

  // ** UI ** //

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isMobile = context.isMobile;
    final list = _list;
    final now = DateTime.now();
    final handlers = PlatformUserActionHandlers(
      onEdit: (u) => _openSheet(user: u),
      onResetPassword: _onResetPassword,
      onRevokeSessions: _onRevokeSessions,
      onToggleActive: _onToggleActive,
      onOpenCompany: _openCompany,
    );

    final Widget content;
    if (_hasError) {
      content = AppLoadError(
        message: l10n.platformUsersLoadError,
        retryLabel: l10n.commonRetry,
        onRetry: _load,
      );
    } else if (list == null) {
      content = const AppListSkeleton();
    } else if (list.items.isEmpty) {
      content = AppCard(child: AppEmptyState(message: l10n.platformUsersEmpty));
    } else {
      content = LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          if (width >= PlatformUsersTable.minWidthCompact) {
            return PlatformUsersTable(
              users: list.items,
              now: now,
              handlers: handlers,
              busyIds: _busyIds,
              compactActions: width < PlatformUsersTable.minWidthFull,
            );
          }
          return PlatformUsersCardList(
            users: list.items,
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
          PlatformUsersHeader(onCreate: () => _openSheet()),
          AppTabBar<PlatformUsersRoleTab>(
            selected: widget.tab,
            onSelected: (tab) => _goWith(tab: tab, query: _search.text),
            tabs: [
              for (final tab in PlatformUsersRoleTab.values)
                AppTabItem(
                  value: tab,
                  label: tab.label(l10n),
                  count: list == null
                      ? null
                      : tab == PlatformUsersRoleTab.admins
                      ? list.adminsCount
                      : list.employeesCount,
                ),
            ],
          ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: AppSearchField(
                controller: _search,
                hintText: l10n.platformUsersSearchHint,
                semanticLabel: l10n.platformUsersSearchLabel,
                clearTooltip: l10n.commonClearSearch,
                onChanged: _onSearchChanged,
                onSubmitted: (text) => _goWith(tab: widget.tab, query: text),
              ),
            ),
          ),
          // Al cambiar filtros se mantiene la lista anterior, atenuada.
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
