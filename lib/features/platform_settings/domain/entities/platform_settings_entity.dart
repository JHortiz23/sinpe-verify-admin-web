import 'package:sinpe_verify_admin_web/core/value_objects/email_address.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/phone_number.dart';
import 'package:sinpe_verify_admin_web/features/platform_settings/domain/value_objects/expiry_warning_days.dart';

/// Configuración que aplica a todas las compañías (`platform_settings`).
class PlatformSettingsEntity {
  /// Aparecen en los mensajes de bloqueo del ingreso.
  final EmailAddress supportEmail;
  final PhoneNumber supportPhone;
  final ExpiryWarningDays expiryWarningDays;
  final bool autoBlockOnExpiry;
  final bool notifyCompanyAdmins;
  final bool require2faSuperAdmin;

  const PlatformSettingsEntity({
    required this.supportEmail,
    required this.supportPhone,
    required this.expiryWarningDays,
    required this.autoBlockOnExpiry,
    required this.notifyCompanyAdmins,
    required this.require2faSuperAdmin,
  });

  /// Cambios que bajan la seguridad o la protección de los comercios: se
  /// confirman antes de guardar.
  bool turnsOffTwoFactor(PlatformSettingsEntity next) =>
      require2faSuperAdmin && !next.require2faSuperAdmin;

  bool turnsOffAutoBlock(PlatformSettingsEntity next) =>
      autoBlockOnExpiry && !next.autoBlockOnExpiry;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlatformSettingsEntity &&
          supportEmail == other.supportEmail &&
          supportPhone == other.supportPhone &&
          expiryWarningDays == other.expiryWarningDays &&
          autoBlockOnExpiry == other.autoBlockOnExpiry &&
          notifyCompanyAdmins == other.notifyCompanyAdmins &&
          require2faSuperAdmin == other.require2faSuperAdmin;

  @override
  int get hashCode => Object.hash(
    supportEmail,
    supportPhone,
    expiryWarningDays,
    autoBlockOnExpiry,
    notifyCompanyAdmins,
    require2faSuperAdmin,
  );
}

/// La configuración y quién la cambió por última vez.
class PlatformSettingsSnapshot {
  final PlatformSettingsEntity settings;

  /// Nulos si nunca se cambió.
  final String? updatedBy;
  final DateTime? updatedAt;

  const PlatformSettingsSnapshot({
    required this.settings,
    this.updatedBy,
    this.updatedAt,
  });
}
