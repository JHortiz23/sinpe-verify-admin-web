import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';

/// Opción de [AppSelectField].
class AppSelectOption<T> {
  const AppSelectOption({required this.value, required this.label});

  final T value;
  final String label;
}

/// Selector de una opción con la etiqueta encima, con el mismo estilo que
/// `AppTextField` e integrado a `Form` ([validator]).
class AppSelectField<T> extends StatelessWidget {
  const AppSelectField({
    super.key,
    required this.label,
    required this.options,
    required this.value,
    required this.onChanged,
    this.hintText,
    this.isRequired = false,
    this.validator,
  });

  final String label;
  final List<AppSelectOption<T>> options;
  final T? value;
  final ValueChanged<T?> onChanged;
  final String? hintText;
  final bool isRequired;
  final FormFieldValidator<T>? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        Text(
          isRequired ? '$label *' : label,
          style: AppText.body2.copyWith(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: AppTheme.text,
          ),
        ),
        // Hover y opción resaltada con los colores del tema, no el gris de
        // Material.
        Theme(
          data: Theme.of(context).copyWith(
            focusColor: AppTheme.menuHover,
            hoverColor: AppTheme.menuHover,
            highlightColor: AppTheme.menuActiveBg,
            splashColor: AppTheme.menuHover,
          ),
          child: DropdownButtonFormField<T>(
            initialValue: value,
            isExpanded: true,
            validator: validator,
            onChanged: onChanged,
            icon: const Icon(
              LucideIcons.chevronDown,
              size: 18,
              color: AppTheme.textSubtle,
            ),
            dropdownColor: AppTheme.surface,
            borderRadius: BorderRadius.circular(AppTheme.radiusSm),
            style: AppText.body2.copyWith(color: AppTheme.text),
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: AppText.body2.copyWith(color: AppTheme.textMuted),
              errorMaxLines: 2,
            ),
            items: [
              for (final option in options)
                DropdownMenuItem<T>(
                  value: option.value,
                  child: Text(option.label, overflow: TextOverflow.ellipsis),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
