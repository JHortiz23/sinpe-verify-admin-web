import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';

/// Campo de formulario con su etiqueta encima ("Nombre comercial *").
///
/// - [isRequired] agrega " *" a la etiqueta (la validación la hace [validator]).
/// - [numeric] usa cifras tabulares (cédulas, teléfonos, cantidades).
/// - [maxLines] > 1 = área de texto (ej. dirección).
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    this.controller,
    this.hintText,
    this.isRequired = false,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.autofillHints,
    this.maxLines = 1,
    this.maxLength,
    this.numeric = false,
    this.enabled = true,
  });

  final String label;
  final TextEditingController? controller;
  final String? hintText;
  final bool isRequired;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final Iterable<String>? autofillHints;
  final int maxLines;
  final int? maxLength;
  final bool numeric;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final style = numeric
        ? AppText.body2.copyWith(
            fontFeatures: const [FontFeature.tabularFigures()],
          )
        : AppText.body2;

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
        TextFormField(
          controller: controller,
          enabled: enabled,
          style: style,
          validator: validator,
          onChanged: onChanged,
          onFieldSubmitted: onSubmitted,
          keyboardType: maxLines > 1 ? TextInputType.multiline : keyboardType,
          textInputAction: maxLines > 1
              ? TextInputAction.newline
              : textInputAction,
          inputFormatters: [
            if (maxLength != null) LengthLimitingTextInputFormatter(maxLength),
            ...?inputFormatters,
          ],
          autofillHints: autofillHints,
          minLines: maxLines > 1 ? maxLines : null,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: style.copyWith(color: AppTheme.textMuted),
            errorMaxLines: 2,
          ),
        ),
      ],
    );
  }
}
