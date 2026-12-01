import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';

/// Pasos de un asistente: "① Datos del negocio ② Licencia ③ …".
/// El actual va en verde; los anteriores, con check verde suave.
/// Si no caben en una línea, pasan a la siguiente.
class AppStepIndicator extends StatelessWidget {
  const AppStepIndicator({
    super.key,
    required this.steps,
    required this.current,
    required this.semanticLabel,
  });

  final List<String> steps;

  /// Índice del paso actual (desde 0).
  final int current;

  /// Ej. "Paso 1 de 3".
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel,
      container: true,
      child: Wrap(
        spacing: 16,
        runSpacing: 8,
        children: [
          for (var i = 0; i < steps.length; i++)
            _Step(
              number: i + 1,
              label: steps[i],
              state: i < current
                  ? _StepState.done
                  : i == current
                  ? _StepState.current
                  : _StepState.upcoming,
            ),
        ],
      ),
    );
  }
}

enum _StepState { done, current, upcoming }

class _Step extends StatelessWidget {
  const _Step({required this.number, required this.label, required this.state});

  final int number;
  final String label;
  final _StepState state;

  @override
  Widget build(BuildContext context) {
    final (bg, border, fg) = switch (state) {
      _StepState.done => (
        AppTheme.successBg,
        AppTheme.successBg,
        AppTheme.successFg,
      ),
      _StepState.current => (
        AppTheme.primary,
        AppTheme.primary,
        AppTheme.surface,
      ),
      _StepState.upcoming => (
        AppTheme.surface,
        AppTheme.borderStrong,
        AppTheme.textSubtle,
      ),
    };

    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 8,
      children: [
        Container(
          width: 26,
          height: 26,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: bg,
            shape: BoxShape.circle,
            border: Border.all(color: border),
          ),
          child: state == _StepState.done
              ? Icon(LucideIcons.check, size: 14, color: fg)
              : Text(
                  '$number',
                  style: AppText.caption.copyWith(
                    color: fg,
                    fontWeight: FontWeight.w600,
                  ),
                ),
        ),
        Text(
          label,
          style: AppText.body2.copyWith(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: state == _StepState.current
                ? AppTheme.text
                : AppTheme.textSubtle,
          ),
        ),
      ],
    );
  }
}
