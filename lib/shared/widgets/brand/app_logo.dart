import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';

/// Logo de SINPE VERIFY: escudo en cuadro verde + nombre de la marca.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 40});

  /// Lado del cuadro del ícono.
  final double size;

  static const String brandName = 'SINPE VERIFY';

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: AppTheme.primary,
            borderRadius: BorderRadius.circular(AppTheme.radiusMd),
          ),
          child: Icon(
            LucideIcons.shieldCheck,
            color: AppTheme.surface,
            size: size * 0.5,
          ),
        ),
        SizedBox(width: size * 0.3),
        Text(
          brandName,
          style: AppText.h3.copyWith(
            fontSize: size * 0.45,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
