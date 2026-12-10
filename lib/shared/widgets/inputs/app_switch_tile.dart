import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';

/// Interruptor con título y descripción (ej. "Bloquear el acceso al vencer
/// la licencia"). Se puede tocar el interruptor o el texto.
class AppSwitchTile extends StatelessWidget {
  const AppSwitchTile({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.description,
  });

  final String label;
  final String? description;
  final bool value;

  /// Nulo = deshabilitado.
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final enabled = onChanged != null;

    return Semantics(
      toggled: value,
      enabled: enabled,
      label: label,
      hint: description,
      excludeSemantics: true,
      child: InkWell(
        onTap: enabled ? () => onChanged!(!value) : null,
        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
        hoverColor: AppTheme.menuHover,
        highlightColor: AppTheme.menuHover,
        splashColor: AppTheme.menuHover,
        focusColor: AppTheme.menuHover,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 1),
                child: AppSwitch(value: value, enabled: enabled),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    Text(
                      label,
                      style: AppText.body2.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (description != null)
                      Text(
                        description!,
                        style: AppText.caption.copyWith(
                          color: AppTheme.textSubtle,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Interruptor como el del prototipo: 44×26, gris apagado, verde encendido.
/// Solo dibuja; el toque lo maneja quien lo contiene (ej. [AppSwitchTile]).
class AppSwitch extends StatelessWidget {
  const AppSwitch({super.key, required this.value, this.enabled = true});

  final bool value;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: enabled ? 1 : 0.5,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 44,
        height: 26,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: value ? AppTheme.primary : AppTheme.borderHover,
          borderRadius: BorderRadius.circular(13),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 150),
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 20,
            height: 20,
            decoration: const BoxDecoration(
              color: AppTheme.surface,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
