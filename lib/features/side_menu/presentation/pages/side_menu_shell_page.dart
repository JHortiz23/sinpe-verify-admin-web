import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sinpe_verify_admin_web/application/injector.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/core/session/app_session.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/domain/entities/menu_section_entity.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_admin_top_bar.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_bottom_nav.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_rail.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_sidebar.dart';

/// Estructura de las pantallas con sesión: menú + barra superior + contenido
/// del módulo. (Por ahora solo el Super Admin tiene barra superior.)
///
/// - Escritorio: menú lateral completo.
/// - Tablet: menú colapsado (solo íconos).
/// - Móvil: barra inferior con "Más".
///
/// El menú se pide al repositorio según el usuario (hoy datos de prueba,
/// mañana la base).
class SideMenuShellPage extends StatefulWidget {
  const SideMenuShellPage({
    super.key,
    required this.currentPath,
    required this.child,
  });

  final String currentPath;
  final Widget child;

  @override
  State<SideMenuShellPage> createState() => _SideMenuShellPageState();
}

class _SideMenuShellPageState extends State<SideMenuShellPage> {
  List<MenuSectionEntity> _sections = const [];
  bool _isLoading = true;
  bool _hasError = false;
  String? _loadedForUserId;

  AppUser? get _user => AppSession.instance.user;

  @override
  void initState() {
    super.initState();
    _loadMenu();
  }

  @override
  void didUpdateWidget(covariant SideMenuShellPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Si cambió el usuario (otra sesión), se vuelve a pedir el menú.
    if (_user != null && _user!.id != _loadedForUserId) _loadMenu();
  }

  Future<void> _loadMenu() async {
    final user = _user;
    if (user == null) return;

    setState(() {
      _isLoading = true;
      _hasError = false;
    });
    try {
      final sections = await Injector.getSideMenuUseCase(user);
      if (!mounted) return;
      setState(() {
        _sections = sections;
        _loadedForUserId = user.id;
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

  void _onSelect(MenuItemEntity item) => context.go(item.path);

  void _onLogout() => AppSession.instance.signOut();

  @override
  Widget build(BuildContext context) {
    final user = _user;
    // El router saca al usuario de aquí al cerrar sesión; mientras tanto, nada.
    if (user == null) return const SizedBox.shrink();

    final activeItem = _sections.activeItemFor(widget.currentPath);

    return Scaffold(
      backgroundColor: AppTheme.bg,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final screenSize = Breakpoints.of(constraints.maxWidth);
          final isMobile = screenSize == ScreenSize.mobile;
          final topBar = user.role.isPlatform
              ? SideMenuAdminTopBar(
                  user: user,
                  compact: isMobile,
                  onLogout: _onLogout,
                )
              : null;

          if (isMobile) {
            return Column(
              children: [
                ?topBar,
                Expanded(child: widget.child),
                SideMenuBottomNav(
                  user: user,
                  sections: _sections,
                  activeItem: activeItem,
                  isLoading: _isLoading,
                  hasError: _hasError,
                  onSelect: _onSelect,
                  onRetry: _loadMenu,
                  onLogout: _onLogout,
                  showAccount: topBar == null,
                ),
              ],
            );
          }

          final menu = screenSize == ScreenSize.desktop
              ? SideMenuSidebar(
                  user: user,
                  sections: _sections,
                  activeItem: activeItem,
                  isLoading: _isLoading,
                  hasError: _hasError,
                  onSelect: _onSelect,
                  onRetry: _loadMenu,
                  onLogout: _onLogout,
                  showAccount: topBar == null,
                )
              : SideMenuRail(
                  user: user,
                  sections: _sections,
                  activeItem: activeItem,
                  isLoading: _isLoading,
                  hasError: _hasError,
                  onSelect: _onSelect,
                  onRetry: _loadMenu,
                  onLogout: _onLogout,
                  showAccount: topBar == null,
                );

          return Row(
            children: [
              menu,
              Expanded(
                child: Column(
                  children: [
                    ?topBar,
                    Expanded(child: widget.child),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
