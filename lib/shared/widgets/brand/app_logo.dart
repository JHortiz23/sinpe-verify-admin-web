import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';

/// Logo de SINPE VERIFY: escudo en cuadro + nombre de la marca.
///
/// - [AppLogo.new]: versión clara (panel del comercio, login).
/// - [AppLogo.admin]: versión para fondo oscuro con la etiqueta "ADMIN"
///   (panel del Super Admin).
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 40, this.showName = true})
      : _isAdmin = false,
        adminLabel = null;

  const AppLogo.admin({
    super.key,
    required String this.adminLabel,
    this.size = 32,
    this.showName = true,
  }) : _isAdmin = true;

  /// Lado del cuadro del ícono.
  final double size;

  /// Si es falso, solo se muestra el ícono (ej. menú colapsado).
  final bool showName;

  /// Texto de la etiqueta del panel administrativo (traducido).
  final String? adminLabel;

  final bool _isAdmin;

  static const String brandName = 'SINPE VERIFY';

  @override
  Widget build(BuildContext context) {
    final icon = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: _isAdmin ? AppTheme.adminLogoBg : AppTheme.primary,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      child: Icon(
        LucideIcons.shieldCheck,
        color: _isAdmin ? AppTheme.adminSidebar : AppTheme.surface,
        size: size * 0.5,
      ),
    );

    if (!showName) return icon;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        icon,
        SizedBox(width: size * 0.3),
        Flexible(
          child: Text(
            brandName,
            overflow: TextOverflow.ellipsis,
            style: AppText.h3.copyWith(
              fontSize: _isAdmin ? 15 : size * 0.45,
              fontWeight: FontWeight.w800,
              color: _isAdmin ? AppTheme.adminSidebarTextStrong : AppTheme.text,
            ),
          ),
        ),
        if (_isAdmin && adminLabel != null) ...[
          const SizedBox(width: 8),
          AppAdminBadge(label: adminLabel!),
        ],
      ],
    );
  }
}

/// Etiqueta "ADMIN" del panel del Super Admin.
///
/// Por defecto es para fondo oscuro (menú lateral). Con [onLight] se invierte
/// (fondo oscuro, texto dorado) para usarla sobre blanco, ej. la barra superior
/// en móvil.
class AppAdminBadge extends StatelessWidget {
  const AppAdminBadge({super.key, required this.label, this.onLight = false});

  final String label;
  final bool onLight;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: onLight ? AppTheme.adminSidebar : AppTheme.adminAccent,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        label,
        style: AppText.caption.copyWith(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
          color: onLight ? AppTheme.adminAccent : AppTheme.adminSidebar,
        ),
      ),
    );
  }
}
