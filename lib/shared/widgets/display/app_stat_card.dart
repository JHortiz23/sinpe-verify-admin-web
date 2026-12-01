import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';

/// Tono de una [AppStatCard]: normal, o resaltada cuando pide atención.
enum AppStatCardTone { neutral, warning, danger }

/// Tarjeta de métrica: etiqueta, cifra grande y un texto o enlace abajo.
///
/// - [detail]: texto gris debajo de la cifra.
/// - [actionLabel]: texto verde con flecha (ej. "Ver licencias"); se usa
///   en lugar de [detail] cuando la tarjeta lleva a otra pantalla.
/// - [onTap]: toda la tarjeta es tocable.
class AppStatCard extends StatelessWidget {
  const AppStatCard({
    super.key,
    required this.label,
    required this.value,
    this.detail,
    this.actionLabel,
    this.tone = AppStatCardTone.neutral,
    this.onTap,
    this.valueFontSize = 26,
  });

  final String label;
  final String value;
  final String? detail;
  final String? actionLabel;
  final AppStatCardTone tone;
  final VoidCallback? onTap;

  /// Tamaño de la cifra. Para textos (ej. "Hace 3 min") usar uno menor.
  final double valueFontSize;

  @override
  Widget build(BuildContext context) {
    final (background, border, labelColor) = switch (tone) {
      AppStatCardTone.neutral => (
        AppTheme.surface,
        AppTheme.border,
        AppTheme.textSubtle,
      ),
      AppStatCardTone.warning => (
        AppTheme.warningSurface,
        AppTheme.warningBorder,
        AppTheme.pendingFg,
      ),
      AppStatCardTone.danger => (
        AppTheme.dangerSurface,
        AppTheme.dangerBorder,
        AppTheme.alertFg,
      ),
    };
    final isHighlighted = tone != AppStatCardTone.neutral;
    final hover = isHighlighted
        ? border.withValues(alpha: 0.25)
        : AppTheme.menuHover;
    final smallText = AppText.body2.copyWith(fontSize: 13, height: 18 / 13);

    return Semantics(
      button: onTap != null,
      child: Material(
        color: background,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusLg),
          side: BorderSide(color: border),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          hoverColor: hover,
          highlightColor: hover,
          splashColor: hover,
          focusColor: hover,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 6,
              children: [
                Text(
                  label,
                  style: smallText.copyWith(
                    color: labelColor,
                    fontWeight: isHighlighted
                        ? FontWeight.w600
                        : FontWeight.w400,
                  ),
                ),
                Text(value, style: AppText.amount(fontSize: valueFontSize)),
                if (actionLabel != null)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 4,
                    children: [
                      Flexible(
                        child: Text(
                          actionLabel!,
                          style: smallText.copyWith(
                            color: AppTheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const Icon(
                        LucideIcons.arrowRight,
                        size: 14,
                        color: AppTheme.primary,
                      ),
                    ],
                  )
                else if (detail != null)
                  Text(
                    detail!,
                    style: smallText.copyWith(color: AppTheme.textSubtle),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
