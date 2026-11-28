import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/features/login/domain/value_objects/username.dart';
import 'package:sinpe_verify_admin_web/features/login/presentation/widgets/login_forgot_password_dialog.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/inputs/app_field_label.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/inputs/app_labeled_checkbox.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/inputs/app_password_field.dart';

/// Formulario de ingreso con usuario y contraseña.
class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _rememberMe = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateUsername(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) return l10n.loginUsernameRequired;
    if (!Username.isValid(value)) return l10n.loginUsernameInvalid;
    return null;
  }

  String? _validatePassword(String? value, AppLocalizations l10n) {
    if (value == null || value.isEmpty) return l10n.loginPasswordRequired;
    return null;
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    // TODO: conectar con LoginUseCase cuando se defina la librería de estado
    // y exista la capa de datos.
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Form(
      key: _formKey,
      child: AutofillGroup(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.loginTitle, style: AppText.h1),
            const SizedBox(height: 6),
            Text(
              l10n.loginSubtitle,
              style: AppText.body2.copyWith(color: AppTheme.textMuted),
            ),
            const SizedBox(height: 28),
            AppFieldLabel(l10n.loginUsernameLabel),
            TextFormField(
              controller: _usernameController,
              style: AppText.body2,
              decoration: InputDecoration(hintText: l10n.loginUsernameHint),
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.username],
              autocorrect: false,
              enableSuggestions: false,
              validator: (value) => _validateUsername(value, l10n),
            ),
            const SizedBox(height: 20),
            AppFieldLabel(l10n.loginPasswordLabel),
            AppPasswordField(
              controller: _passwordController,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _submit(),
              validator: (value) => _validatePassword(value, l10n),
            ),
            const SizedBox(height: 12),
            // Wrap: en pantallas muy angostas el enlace baja a la siguiente línea.
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              runSpacing: 4,
              children: [
                AppLabeledCheckbox(
                  value: _rememberMe,
                  label: l10n.loginRememberMe,
                  onChanged: (value) => setState(() => _rememberMe = value),
                ),
                TextButton(
                  onPressed: () => showLoginForgotPasswordDialog(context),
                  child: Text(
                    l10n.loginForgotPassword,
                    style: AppText.caption.copyWith(
                      color: AppTheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 52,
              child: FilledButton(
                onPressed: _submit,
                child: Text(
                  l10n.loginSubmit,
                  style: AppText.button.copyWith(
                    color: AppTheme.surface,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
