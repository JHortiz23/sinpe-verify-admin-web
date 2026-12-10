import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/injector.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/email_address.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/username.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/entities/platform_user_entity.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/errors/platform_users_failure.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/buttons/app_secondary_button.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_inline_alert.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_notice.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/inputs/app_option_card.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/inputs/app_select_field.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/inputs/app_text_field.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_side_sheet.dart';

/// Lo que devuelve el panel al cerrarse después de guardar.
sealed class PlatformUserSheetResult {
  const PlatformUserSheetResult();
}

/// Usuario creado: hay que entregarle estas credenciales.
class PlatformUserCreated extends PlatformUserSheetResult {
  const PlatformUserCreated({
    required this.fullName,
    required this.username,
    required this.temporaryPassword,
  });

  final String fullName;
  final String username;
  final String temporaryPassword;
}

/// Cambios guardados.
class PlatformUserSaved extends PlatformUserSheetResult {
  const PlatformUserSaved();
}

/// Panel lateral para crear un usuario o editar uno (nombre, correo,
/// usuario, compañía y rol). Guarda él mismo para mostrar los errores
/// (usuario repetido, límite de la licencia) sin cerrarse.
class PlatformUsersFormSheet extends StatefulWidget {
  const PlatformUsersFormSheet({
    super.key,
    required this.companies,
    this.user,
    this.initialRole = UserRole.admin,
  });

  final List<CompanyOptionEntity> companies;

  /// Nulo = crear.
  final PlatformUserEntity? user;

  /// Rol propuesto al crear (el de la pestaña abierta).
  final UserRole initialRole;

  @override
  State<PlatformUsersFormSheet> createState() => _PlatformUsersFormSheetState();
}

class _PlatformUsersFormSheetState extends State<PlatformUsersFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _email;
  late final TextEditingController _username;
  String? _companyId;
  late UserRole _role;

  bool _usernameEdited = false;
  bool _attempted = false;
  bool _isSaving = false;

  /// Errores que vienen del servidor.
  String? _usernameError;
  String? _error;

  bool get _isEditing => widget.user != null;

  @override
  void initState() {
    super.initState();
    final user = widget.user;
    _name = TextEditingController(text: user?.fullName ?? '');
    _email = TextEditingController(text: user?.email ?? '');
    _username = TextEditingController(text: user?.username ?? '');
    _companyId = user?.companyId;
    _role = user?.role ?? widget.initialRole;
    // Al editar no se sugiere el usuario: ya tiene uno.
    _usernameEdited = _isEditing;
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _username.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    setState(() {
      _attempted = true;
      _usernameError = null;
      _error = null;
    });
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final draft = PlatformUserDraft(
      fullName: _name.text.trim(),
      email: EmailAddress(_email.text),
      username: Username(_username.text),
      companyId: _companyId!,
      role: _role,
    );

    setState(() => _isSaving = true);
    try {
      final PlatformUserSheetResult result;
      if (_isEditing) {
        await Injector.updatePlatformUserUseCase(widget.user!.id, draft);
        result = const PlatformUserSaved();
      } else {
        final password = await Injector.createPlatformUserUseCase(draft);
        result = PlatformUserCreated(
          fullName: draft.fullName,
          username: draft.username.value,
          temporaryPassword: password,
        );
      }
      if (mounted) Navigator.of(context).pop(result);
    } on PlatformUsersFailure catch (failure) {
      if (!mounted) return;
      setState(() {
        _isSaving = false;
        switch (failure) {
          case PlatformUsernameTakenFailure():
            _usernameError = l10n.platformUsersErrorUsernameTaken;
            _formKey.currentState?.validate();
          case PlatformUserLimitReachedFailure(:final maxUsers):
            _error = l10n.platformUsersErrorUserLimit(maxUsers);
          default:
            _error = l10n.platformUsersErrorGeneric;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    String? required(String? v) =>
        (v ?? '').trim().isEmpty ? l10n.platformUsersErrorRequired : null;

    return AppSideSheet(
      title: _isEditing
          ? l10n.platformUsersSheetEditTitle
          : l10n.platformUsersSheetCreateTitle,
      closeTooltip: l10n.commonClose,
      footer: [
        AppSecondaryButton(
          label: l10n.commonCancel,
          onPressed: _isSaving ? null : () => Navigator.of(context).pop(),
        ),
        FilledButton(
          onPressed: _isSaving ? null : _save,
          style: FilledButton.styleFrom(
            minimumSize: const Size(0, 44),
            padding: const EdgeInsets.symmetric(horizontal: 16),
          ),
          child: _isSaving
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppTheme.surface,
                  ),
                )
              : Text(
                  _isEditing
                      ? l10n.commonSaveChanges
                      : l10n.platformUsersCreate,
                ),
        ),
      ],
      body: Form(
        key: _formKey,
        autovalidateMode: _attempted
            ? AutovalidateMode.onUserInteraction
            : AutovalidateMode.disabled,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            AppTextField(
              label: l10n.platformUsersFieldName,
              hintText: l10n.platformUsersFieldNameHint,
              controller: _name,
              isRequired: true,
              maxLength: 120,
              validator: required,
              textInputAction: TextInputAction.next,
              onChanged: (name) {
                if (!_usernameEdited) {
                  _username.text = Username.suggestFrom(name);
                }
              },
            ),
            AppTextField(
              label: l10n.platformUsersFieldEmail,
              hintText: l10n.platformUsersFieldEmailHint,
              controller: _email,
              isRequired: true,
              maxLength: 160,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              validator: (v) =>
                  required(v) ??
                  (EmailAddress.isValid(v!)
                      ? null
                      : l10n.platformUsersErrorEmail),
            ),
            AppTextField(
              label: l10n.platformUsersFieldUsername,
              hintText: l10n.platformUsersFieldUsernameHint,
              controller: _username,
              isRequired: true,
              maxLength: 40,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9.]')),
                TextInputFormatter.withFunction(
                  (_, value) => value.copyWith(text: value.text.toLowerCase()),
                ),
              ],
              validator: (v) =>
                  required(v) ??
                  (Username.isValid(v!)
                      ? null
                      : l10n.platformUsersErrorUsername) ??
                  _usernameError,
              onChanged: (_) {
                _usernameEdited = true;
                if (_usernameError != null) {
                  setState(() => _usernameError = null);
                }
              },
            ),
            AppSelectField<String>(
              label: l10n.platformUsersFieldCompany,
              hintText: l10n.platformUsersFieldCompanyHint,
              isRequired: true,
              value: _companyId,
              options: [
                for (final c in widget.companies)
                  AppSelectOption(value: c.id, label: c.name),
              ],
              validator: (v) =>
                  v == null ? l10n.platformUsersErrorRequired : null,
              onChanged: (v) => setState(() => _companyId = v),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 8,
              children: [
                Text(
                  l10n.platformUsersFieldRole,
                  style: AppText.body2.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                AppOptionCard(
                  title: l10n.commonRoleAdmin,
                  description: l10n.platformUsersRoleAdminDesc,
                  selected: _role == UserRole.admin,
                  onTap: () => setState(() => _role = UserRole.admin),
                ),
                AppOptionCard(
                  title: l10n.commonRoleEmployee,
                  description: l10n.platformUsersRoleEmployeeDesc,
                  selected: _role == UserRole.employee,
                  onTap: () => setState(() => _role = UserRole.employee),
                ),
              ],
            ),
            if (_role == UserRole.employee)
              AppNotice(
                icon: LucideIcons.store,
                message: l10n.platformUsersEmployeeNote,
              ),
            if (_error != null) AppInlineAlert(message: _error!),
          ],
        ),
      ),
    );
  }
}
