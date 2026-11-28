import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/presentation/widgets/side_menu_palette.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/loading/app_skeleton_box.dart';

/// Esqueleto del menú mientras carga (forma real: encabezados y opciones).
class SideMenuSkeleton extends StatelessWidget {
  const SideMenuSkeleton({super.key, required this.palette, this.iconsOnly = false});

  final SideMenuPalette palette;

  /// Para el menú colapsado: solo cuadros del tamaño de un ícono.
  final bool iconsOnly;

  @override
  Widget build(BuildContext context) {
    final color = palette.isDark ? palette.itemActiveBg : AppTheme.border;

    if (iconsOnly) {
      return Column(
        children: List.generate(
          6,
          (_) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: AppSkeletonBox(width: 40, height: 40, color: color),
          ),
        ),
      );
    }

    Widget row(double width) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Row(
            children: [
              AppSkeletonBox(width: 18, height: 18, radius: 4, color: color),
              const SizedBox(width: 10),
              AppSkeletonBox(width: width, height: 12, radius: 4, color: color),
            ],
          ),
        );
    Widget header() => Padding(
          padding: const EdgeInsets.fromLTRB(10, 18, 10, 6),
          child: AppSkeletonBox(width: 72, height: 9, radius: 3, color: color),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        row(90),
        header(),
        row(130),
        row(80),
        header(),
        row(100),
        header(),
        row(110),
        row(90),
      ],
    );
  }
}

/// Error al cargar el menú, con opción de reintentar.
class SideMenuLoadError extends StatelessWidget {
  const SideMenuLoadError({
    super.key,
    required this.palette,
    required this.onRetry,
    this.compact = false,
  });

  final SideMenuPalette palette;
  final VoidCallback onRetry;

  /// Para el menú colapsado o la barra inferior: solo el botón.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final button = TextButton(
      onPressed: onRetry,
      child: Text(
        l10n.sideMenuRetry,
        style: AppText.button.copyWith(
          color: palette.isDark ? palette.badgeBg : AppTheme.primary,
        ),
      ),
    );
    if (compact) return button;

    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.sideMenuLoadError,
            style: AppText.body2.copyWith(color: palette.itemText),
          ),
          const SizedBox(height: 4),
          button,
        ],
      ),
    );
  }
}
