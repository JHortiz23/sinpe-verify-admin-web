import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/email_address.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/phone_number.dart';
import 'package:sinpe_verify_admin_web/features/platform_settings/domain/entities/platform_settings_entity.dart';
import 'package:sinpe_verify_admin_web/features/platform_settings/domain/value_objects/expiry_warning_days.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/buttons/app_secondary_button.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/inputs/app_switch_tile.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/inputs/app_text_field.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_responsive_grid.dart';

/// Formulario de la configuración de plataforma, en tres bloques: Soporte,
/// Licencias y Seguridad. "Descartar" y "Guardar" se activan solo si hay
/// cambios. La página lo vuelve a crear (otra `key`) después de guardar.
class PlatformSettingsForm extends StatefulWidget {
  const PlatformSettingsForm({
    super.key,
    required this.initial,
    required this.isSaving,
    required this.onSave,
    this.footer,
  });

  final PlatformSettingsEntity initial;
  final bool isSaving;
  final ValueChanged<PlatformSettingsEntity> onSave;

  /// Texto debajo de los botones (ej. "Última actualización: …").
  final String? footer;

  @override
  State<PlatformSettingsForm> createState() => _PlatformSettingsFormState();
}

class _PlatformSettingsFormState extends State<PlatformSettingsForm> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _days = TextEditingController();
  late bool _autoBlock;
  late bool _notifyAdmins;
  late bool _twoFactor;
  bool _attempted = false;

  @override
  void initState() {
    super.initState();
    _reset();
    for (final c in [_email, _phone, _days]) {
      c.addListener(_refresh);
    }
  }

  /// Vuelve a los valores guardados ("Descartar").
  void _reset() {
    final s = widget.initial;
    _email.text = s.supportEmail.value;
    _phone.text = s.supportPhone.formatted;
    _days.text = '${s.expiryWarningDays.value}';
    _autoBlock = s.autoBlockOnExpiry;
    _notifyAdmins = s.notifyCompanyAdmins;
    _twoFactor = s.require2faSuperAdmin;
    _attempted = false;
    // Los valores guardados son válidos: validar de nuevo borra los errores
    // que hubiera (no se usa FormState.reset: vacía los campos con controller).
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _formKey.currentState?.validate(),
    );
  }

  @override
  void dispose() {
    _email.dispose();
    _phone.dispose();
    _days.dispose();
    super.dispose();
  }

  void _refresh() => setState(() {});

  /// Lo que hay en el formulario, si es válido.
  PlatformSettingsEntity? get _current {
    final days = ExpiryWarningDays.tryParse(_days.text);
    if (!EmailAddress.isValid(_email.text) ||
        !PhoneNumber.isValid(_phone.text) ||
        days == null) {
      return null;
    }
    return PlatformSettingsEntity(
      supportEmail: EmailAddress(_email.text),
      supportPhone: PhoneNumber(_phone.text),
      expiryWarningDays: days,
      autoBlockOnExpiry: _autoBlock,
      notifyCompanyAdmins: _notifyAdmins,
      require2faSuperAdmin: _twoFactor,
    );
  }

  /// Hay cambios si algo difiere de lo guardado (o si un campo quedó inválido).
  bool get _isDirty {
    final current = _current;
    return current == null || current != widget.initial;
  }

  void _save() {
    setState(() => _attempted = true);
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final current = _current;
    if (current != null) widget.onSave(current);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final busy = widget.isSaving;
    final canAct = _isDirty && !busy;

    String? required(String? v) =>
        (v ?? '').trim().isEmpty ? l10n.platformSettingsErrorRequired : null;

    return AppCard(
      padding: EdgeInsets.all(context.isMobile ? 16 : 24),
      child: Form(
        key: _formKey,
        autovalidateMode: _attempted
            ? AutovalidateMode.onUserInteraction
            : AutovalidateMode.disabled,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 20,
          children: [
            _Section(
              title: l10n.platformSettingsSupportSection,
              hint: l10n.platformSettingsSupportHint,
              child: AppResponsiveGrid(
                minItemWidth: 220,
                equalHeight: false,
                children: [
                  AppTextField(
                    label: l10n.platformSettingsSupportEmail,
                    hintText: l10n.platformSettingsSupportEmailHint,
                    controller: _email,
                    maxLength: 160,
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) =>
                        required(v) ??
                        (EmailAddress.isValid(v!)
                            ? null
                            : l10n.platformSettingsErrorEmail),
                  ),
                  AppTextField(
                    label: l10n.platformSettingsSupportPhone,
                    hintText: l10n.platformSettingsSupportPhoneHint,
                    controller: _phone,
                    numeric: true,
                    maxLength: 10,
                    keyboardType: TextInputType.phone,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9 -]')),
                    ],
                    validator: (v) =>
                        required(v) ??
                        (PhoneNumber.isValid(v!)
                            ? null
                            : l10n.platformSettingsErrorPhone),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            _Section(
              title: l10n.platformSettingsLicensesSection,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 12,
                children: [
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 260),
                      child: AppTextField(
                        label: l10n.platformSettingsWarningDays,
                        controller: _days,
                        numeric: true,
                        maxLength: 2,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (v) =>
                            ExpiryWarningDays.tryParse(v ?? '') == null
                            ? l10n.platformSettingsErrorDays
                            : null,
                      ),
                    ),
                  ),
                  AppSwitchTile(
                    label: l10n.platformSettingsAutoBlock,
                    description: l10n.platformSettingsAutoBlockDesc,
                    value: _autoBlock,
                    onChanged: busy
                        ? null
                        : (v) => setState(() => _autoBlock = v),
                  ),
                  AppSwitchTile(
                    label: l10n.platformSettingsNotifyAdmins,
                    description: l10n.platformSettingsNotifyAdminsDesc,
                    value: _notifyAdmins,
                    onChanged: busy
                        ? null
                        : (v) => setState(() => _notifyAdmins = v),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            _Section(
              title: l10n.platformSettingsSecuritySection,
              child: AppSwitchTile(
                label: l10n.platformSettingsTwoFactor,
                description: l10n.platformSettingsTwoFactorDesc,
                value: _twoFactor,
                onChanged: busy ? null : (v) => setState(() => _twoFactor = v),
              ),
            ),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 12,
              runSpacing: 8,
              children: [
                AppSecondaryButton(
                  label: l10n.commonDiscard,
                  onPressed: canAct ? () => setState(_reset) : null,
                ),
                FilledButton(
                  onPressed: canAct ? _save : null,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(0, 44),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                  ),
                  child: busy
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppTheme.surface,
                          ),
                        )
                      : Text(l10n.commonSave),
                ),
              ],
            ),
            if (widget.footer != null)
              Text(
                widget.footer!,
                textAlign: TextAlign.end,
                style: AppText.caption.copyWith(color: AppTheme.textSubtle),
              ),
          ],
        ),
      ),
    );
  }
}

/// Bloque con título (y nota opcional) encima de sus campos.
class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child, this.hint});

  final String title;
  final String? hint;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 2,
          children: [
            Semantics(header: true, child: Text(title, style: AppText.h3)),
            if (hint != null)
              Text(
                hint!,
                style: AppText.caption.copyWith(color: AppTheme.textSubtle),
              ),
          ],
        ),
        child,
      ],
    );
  }
}
