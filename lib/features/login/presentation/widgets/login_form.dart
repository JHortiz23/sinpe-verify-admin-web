import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/injector.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/session/app_session.dart';
import 'package:sinpe_verify_admin_web/features/login/domain/entities/login_credentials_entity.dart';
import 'package:sinpe_verify_admin_web/features/login/domain/errors/login_failure.dart';
import 'package:sinpe_verify_admin_web/features/login/domain/value_objects/username.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_inline_alert.dart';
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
  bool _isSubmitting = false;
  String? _errorMessage;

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

  /// Mensaje específico por cada bloqueo de acceso (SPEC: nunca genérico).
  String _messageFor(LoginFailure failure, AppLocalizations l10n) =>
      switch (failure) {
        LoginInvalidCredentialsFailure() => l10n.loginErrorInvalidCredentials,
        // TODO: textos de usuario inactivo, compañía suspendida y licencia
        // vencida cuando el backend los devuelva.
        _ => l10n.loginErrorInvalidCredentials,
      };

  Future<void> _submit() async {
    if (_isSubmitting) return;
    setState(() => _errorMessage = null);
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final l10n = AppLocalizations.of(context);
    setState(() => _isSubmitting = true);
    try {
      final user = await Injector.loginUseCase(
        LoginCredentialsEntity(
          username: Username(_usernameController.text),
          password: _passwordController.text,
          rememberMe: _rememberMe,
        ),
      );
      // El router escucha la sesión y lleva al inicio del rol.
      AppSession.instance.signIn(user);
    } on LoginFailure catch (failure) {
      if (!mounted) return;
      setState(() {
        _errorMessage = _messageFor(failure, l10n);
        _isSubmitting = false;
      });
    }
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
            if (_errorMessage != null) ...[
              const SizedBox(height: 12),
              AppInlineAlert(message: _errorMessage!),
            ],
            const SizedBox(height: 20),
            SizedBox(
              height: 52,
              child: FilledButton(
                onPressed: _isSubmitting ? null : _submit,
                style: FilledButton.styleFrom(
                  disabledBackgroundColor: AppTheme.primary.withValues(alpha: 0.7),
                ),
                child: _isSubmitting
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppTheme.surface,
                        ),
                      )
                    : Text(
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
