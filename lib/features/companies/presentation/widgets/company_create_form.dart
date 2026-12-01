import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:sinpe_verify_admin_web/core/entities/license.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/email_address.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/legal_id.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/phone_number.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/username.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/new_company_entity.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';

/// Estado del asistente "Crear compañía": los textos de los tres pasos y
/// los valores que no son texto (plan, fechas). La página lo crea y lo
/// libera; los pasos lo leen y escriben.
class CompanyCreateForm {
  CompanyCreateForm({DateTime? today}) {
    final now = today ?? DateTime.now();
    startsAt = DateTime(now.year, now.month, now.day);
    endsAt = DateTime(now.year + 1, now.month, now.day);
    selectPlan(LicensePlan.pro);
  }

  // Paso 1 · Datos del negocio
  final tradeName = TextEditingController();
  final legalName = TextEditingController();
  final legalId = TextEditingController();
  final phone = TextEditingController();
  final email = TextEditingController();
  final address = TextEditingController();

  // Paso 2 · Licencia
  LicensePlan plan = LicensePlan.pro;
  late DateTime startsAt;
  late DateTime endsAt;
  final maxUsers = TextEditingController();
  final maxLocations = TextEditingController();

  // Paso 3 · Administrador inicial
  final adminName = TextEditingController();
  final adminEmail = TextEditingController();
  final adminUsername = TextEditingController();

  /// Si se editó el usuario a mano, ya no se sugiere desde el nombre.
  bool usernameEdited = false;

  /// Al elegir un plan se proponen sus límites (se pueden cambiar).
  void selectPlan(LicensePlan value) {
    plan = value;
    maxUsers.text = '${value.defaultMaxUsers}';
    maxLocations.text = '${value.defaultMaxLocations}';
  }

  /// Sugiere el usuario a partir del nombre mientras no se haya editado.
  void onAdminNameChanged(String name) {
    if (usernameEdited) return;
    adminUsername.text = InitialAdminDraft.suggestUsername(name);
  }

  /// Arma la compañía con los value objects del dominio. Llamar solo
  /// después de validar los tres pasos.
  NewCompanyEntity toEntity() {
    String? optional(TextEditingController c) =>
        c.text.trim().isEmpty ? null : c.text.trim();

    return NewCompanyEntity(
      business: CompanyBusinessDraft(
        tradeName: tradeName.text.trim(),
        legalName: legalName.text.trim(),
        legalId: LegalId(legalId.text),
        phone: optional(phone) == null ? null : PhoneNumber(phone.text),
        email: optional(email) == null ? null : EmailAddress(email.text),
        address: optional(address),
      ),
      license: CompanyLicenseDraft(
        plan: plan,
        startsAt: startsAt,
        endsAt: endsAt,
        maxUsers: int.parse(maxUsers.text),
        maxLocations: int.parse(maxLocations.text),
      ),
      admin: InitialAdminDraft(
        fullName: adminName.text.trim(),
        email: EmailAddress(adminEmail.text),
        username: Username(adminUsername.text),
      ),
    );
  }

  void dispose() {
    for (final c in [
      tradeName,
      legalName,
      legalId,
      phone,
      email,
      address,
      maxUsers,
      maxLocations,
      adminName,
      adminEmail,
      adminUsername,
    ]) {
      c.dispose();
    }
  }
}

/// Validaciones de los campos (reglas del SPEC, mensajes en l10n).
class CompanyCreateValidators {
  const CompanyCreateValidators(this.l10n);

  final AppLocalizations l10n;

  String? required(String? value) =>
      (value ?? '').trim().isEmpty ? l10n.companyCreateErrorRequired : null;

  String? legalId(String? value) {
    if ((value ?? '').trim().isEmpty) return l10n.companyCreateErrorRequired;
    return LegalId.isValid(value!) ? null : l10n.companyCreateErrorLegalId;
  }

  String? optionalPhone(String? value) {
    if ((value ?? '').trim().isEmpty) return null;
    return PhoneNumber.isValid(value!) ? null : l10n.companyCreateErrorPhone;
  }

  String? optionalEmail(String? value) {
    if ((value ?? '').trim().isEmpty) return null;
    return EmailAddress.isValid(value!) ? null : l10n.companyCreateErrorEmail;
  }

  String? email(String? value) {
    if ((value ?? '').trim().isEmpty) return l10n.companyCreateErrorRequired;
    return EmailAddress.isValid(value!) ? null : l10n.companyCreateErrorEmail;
  }

  String? username(String? value) {
    if ((value ?? '').trim().isEmpty) return l10n.companyCreateErrorRequired;
    return Username.isValid(value!) ? null : l10n.companyCreateErrorUsername;
  }

  String? positiveInt(String? value) {
    final n = int.tryParse((value ?? '').trim());
    return n == null || n < 1 ? l10n.companyCreateErrorLimit : null;
  }

  /// Error del vencimiento según las reglas de la licencia.
  String? licenseEnd(CompanyCreateForm form, DateTime today) {
    final error = CompanyLicenseDraft.validate(
      startsAt: form.startsAt,
      endsAt: form.endsAt,
      maxUsers: 1,
      maxLocations: 1,
      today: today,
    );
    return switch (error) {
      LicenseDraftError.endBeforeStart => l10n.companyCreateErrorEndBeforeStart,
      LicenseDraftError.endInPast => l10n.companyCreateErrorEndInPast,
      _ => null,
    };
  }
}

/// Formateadores de entrada para los campos del asistente.
abstract final class CompanyCreateFormatters {
  static final legalId = [FilteringTextInputFormatter.allow(RegExp(r'[0-9-]'))];
  static final phone = [FilteringTextInputFormatter.allow(RegExp(r'[0-9 -]'))];
  static final digits = [FilteringTextInputFormatter.digitsOnly];
  static final username = [
    FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9.]')),
    const _LowerCaseFormatter(),
  ];
}

class _LowerCaseFormatter extends TextInputFormatter {
  const _LowerCaseFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) => newValue.copyWith(text: newValue.text.toLowerCase());
}
