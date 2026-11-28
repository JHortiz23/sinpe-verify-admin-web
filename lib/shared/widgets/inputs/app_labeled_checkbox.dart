import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';

/// Checkbox con texto; tocar el texto también cambia el valor.
class AppLabeledCheckbox extends StatelessWidget {
  const AppLabeledCheckbox({
    super.key,
    required this.value,
    required this.label,
    required this.onChanged,
  });

  final bool value;
  final String label;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppTheme.radiusSm),
      onTap: () => onChanged(!value),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Checkbox(
              value: value,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
              activeColor: AppTheme.primary,
              side: const BorderSide(color: AppTheme.textMuted),
              onChanged: (v) => onChanged(v ?? false),
            ),
            Flexible(child: Text(label, style: AppText.body2)),
          ],
        ),
      ),
    );
  }
}
