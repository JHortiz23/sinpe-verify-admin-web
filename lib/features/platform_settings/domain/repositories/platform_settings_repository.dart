import 'package:sinpe_verify_admin_web/features/platform_settings/domain/entities/platform_settings_entity.dart';

/// Todos los métodos lanzan [PlatformSettingsFailure] si fallan.
abstract interface class PlatformSettingsRepository {
  Future<PlatformSettingsSnapshot> getSettings();

  /// Guarda y devuelve la configuración con quién y cuándo la cambió.
  /// Queda en la auditoría de plataforma (R12).
  Future<PlatformSettingsSnapshot> saveSettings(
    PlatformSettingsEntity settings,
  );
}
