import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/routes/route_names.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_labels.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/brand/app_logo.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/inputs/app_search_field.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_top_bar.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/navigation/app_user_menu_button.dart';

/// Barra superior del panel del Super Admin: buscador de compañías y perfil.
///
/// - Escritorio y tablet: buscador (máx. 420 px) a la izquierda; avatar,
///   nombre y rol a la derecha.
/// - Móvil: etiqueta "ADMIN", buscador y solo el avatar.
///
/// Buscar (Enter) abre el listado de compañías con `?q=<texto>`.
class SideMenuAdminTopBar extends StatelessWidget {
  const SideMenuAdminTopBar({
    super.key,
    required this.user,
    required this.compact,
    required this.onLogout,
  });

  static const double _searchMaxWidth = 420;

  final AppUser user;
  final bool compact;
  final VoidCallback onLogout;

  void _search(BuildContext context, String text) {
    final query = text.trim();
    context.goNamed(
      RouteNames.adminCompanies,
      queryParameters: query.isEmpty ? const {} : {RoutePaths.searchQuery: query},
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final role = SideMenuLabels.role(l10n, user.role);

    return AppTopBar(
      compact: compact,
      children: [
        if (compact)
          AppAdminBadge(label: l10n.sideMenuAdminBadge, onLight: true),
        Expanded(
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _searchMaxWidth),
              child: AppSearchField(
                hintText: l10n.sideMenuSearchCompaniesHint,
                semanticLabel: l10n.sideMenuSearchCompaniesLabel,
                clearTooltip: l10n.commonClearSearch,
                onSubmitted: (text) => _search(context, text),
              ),
            ),
          ),
        ),
        AppUserMenuButton(
          initials: user.initials,
          name: user.fullName,
          subtitle: role,
          semanticLabel: l10n.sideMenuProfileMenu,
          details: ['$role · ${AppLogo.brandName}'],
          avatarBackgroundColor: AppTheme.adminSidebar,
          avatarForegroundColor: AppTheme.adminAccent,
          compact: compact,
          actions: [
            AppUserMenuAction(
              icon: LucideIcons.logOut,
              label: l10n.sideMenuLogout,
              onPressed: onLogout,
            ),
          ],
        ),
      ],
    );
  }
}
