import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';

/// Campo de fecha con etiqueta: muestra la fecha ("22 nov 2026") y al
/// tocarlo abre el calendario. Se integra con `Form` ([validator]).
class AppDateField extends StatelessWidget {
  const AppDateField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    required this.firstDate,
    required this.lastDate,
    this.validator,
  });

  final String label;
  final DateTime? value;
  final ValueChanged<DateTime> onChanged;
  final DateTime firstDate;
  final DateTime lastDate;
  final FormFieldValidator<DateTime>? validator;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final localizations = MaterialLocalizations.of(context);

    return FormField<DateTime>(
      // La clave hace que el campo tome el valor nuevo cuando cambia desde afuera.
      key: ValueKey(value),
      initialValue: value,
      validator: validator,
      builder: (field) {
        final text = field.value == null
            ? ''
            : DateFormat(
                'd MMM y',
                locale,
              ).format(field.value!).replaceAll('.', '');

        Future<void> pick() async {
          final picked = await showDatePicker(
            context: context,
            initialDate: field.value ?? DateTime.now(),
            firstDate: firstDate,
            lastDate: lastDate,
          );
          if (picked == null) return;
          field.didChange(picked);
          onChanged(picked);
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 6,
          children: [
            Text(
              label,
              style: AppText.body2.copyWith(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppTheme.text,
              ),
            ),
            Semantics(
              button: true,
              label: '$label: $text',
              child: InkWell(
                onTap: pick,
                borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                hoverColor: AppTheme.menuHover,
                highlightColor: AppTheme.menuHover,
                splashColor: AppTheme.menuHover,
                focusColor: AppTheme.menuHover,
                child: InputDecorator(
                  isEmpty: text.isEmpty,
                  decoration: InputDecoration(
                    errorText: field.errorText,
                    errorMaxLines: 2,
                    hintText: localizations.dateHelpText,
                    suffixIcon: const Icon(
                      LucideIcons.calendar,
                      size: 18,
                      color: AppTheme.textSubtle,
                    ),
                  ),
                  child: Text(text, style: AppText.body2),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
