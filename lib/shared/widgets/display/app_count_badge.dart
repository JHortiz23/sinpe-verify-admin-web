import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';

/// Contador en forma de pastilla (ej. pagos pendientes, avisos sin leer).
/// Muestra "99+" a partir de 100.
class AppCountBadge extends StatelessWidget {
  const AppCountBadge({
    super.key,
    required this.count,
    this.backgroundColor = AppTheme.primary,
    this.foregroundColor = AppTheme.surface,
    this.size = 22,
  });

  final int count;
  final Color backgroundColor;
  final Color foregroundColor;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minWidth: size),
      height: size,
      padding: EdgeInsets.symmetric(horizontal: size * 0.27),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(size / 2),
      ),
      child: Text(
        count > 99 ? '99+' : '$count',
        style: AppText.caption.copyWith(
          fontSize: size * 0.52,
          fontWeight: FontWeight.w600,
          color: foregroundColor,
          height: 1,
        ),
      ),
    );
  }
}
