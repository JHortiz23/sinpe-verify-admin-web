import 'package:sinpe_verify_admin_web/core/value_objects/email_address.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/phone_number.dart';
import 'package:sinpe_verify_admin_web/features/platform_settings/domain/entities/platform_settings_entity.dart';
import 'package:sinpe_verify_admin_web/features/platform_settings/domain/value_objects/expiry_warning_days.dart';

/// `platform_settings` llega como filas `{key, value}` (una por clave, como
/// la tabla del SPEC), más `updated_at` / `updated_by`.
abstract final class PlatformSettingsModel {
  static const String supportEmail = 'support_email';
  static const String supportPhone = 'support_phone';
  static const String expiryWarningDays = 'expiry_warning_days';
  static const String autoBlockOnExpiry = 'auto_block_on_expiry';
  static const String notifyCompanyAdmins = 'notify_company_admins';
  static const String require2faSuperAdmin = 'require_2fa_super_admin';

  /// Lanza si falta una clave o un valor no es válido.
  static PlatformSettingsSnapshot fromJson(Map<String, dynamic> json) {
    final values = {
      for (final row
          in (json['settings'] as List<dynamic>).cast<Map<String, dynamic>>())
        row['key'] as String: row['value'],
    };
    final updatedAt = json['updated_at'] as String?;
    return PlatformSettingsSnapshot(
      settings: PlatformSettingsEntity(
        supportEmail: EmailAddress(values[supportEmail] as String),
        supportPhone: PhoneNumber(values[supportPhone] as String),
        expiryWarningDays: ExpiryWarningDays(
          (values[expiryWarningDays] as num).toInt(),
        ),
        autoBlockOnExpiry: values[autoBlockOnExpiry] as bool,
        notifyCompanyAdmins: values[notifyCompanyAdmins] as bool,
        require2faSuperAdmin: values[require2faSuperAdmin] as bool,
      ),
      updatedBy: json['updated_by'] as String?,
      updatedAt: updatedAt == null ? null : DateTime.parse(updatedAt).toUtc(),
    );
  }

  /// Filas `{key, value}` para guardar.
  static List<Map<String, dynamic>> toRows(PlatformSettingsEntity s) => [
    {'key': supportEmail, 'value': s.supportEmail.value},
    {'key': supportPhone, 'value': s.supportPhone.value},
    {'key': expiryWarningDays, 'value': s.expiryWarningDays.value},
    {'key': autoBlockOnExpiry, 'value': s.autoBlockOnExpiry},
    {'key': notifyCompanyAdmins, 'value': s.notifyCompanyAdmins},
    {'key': require2faSuperAdmin, 'value': s.require2faSuperAdmin},
  ];
}
