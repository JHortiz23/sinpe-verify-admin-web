import 'package:sinpe_verify_admin_web/core/mock/platform_mock_db.dart';

abstract interface class PlatformSettingsDataSource {
  /// `{settings: [{key, value}], updated_at, updated_by}`.
  Future<Map<String, dynamic>> getSettings();

  /// [rows]: `[{key, value}]`. Devuelve lo mismo que [getSettings].
  Future<Map<String, dynamic>> saveSettings(List<Map<String, dynamic>> rows);
}

/// Configuración guardada en [PlatformMockDb]. Guardar queda en la
/// auditoría de plataforma ("Configuración actualizada").
///
/// Se reemplazará por un datasource remoto con la misma forma de JSON.
class PlatformSettingsMockDataSource implements PlatformSettingsDataSource {
  const PlatformSettingsMockDataSource({this.now});

  /// Momento de referencia (para pruebas). Por defecto, ahora.
  final DateTime Function()? now;

  DateTime get _now => (now ?? DateTime.now)().toUtc();

  Map<String, dynamic> _response() => {
    'settings': [
      for (final r in PlatformMockDb.settings()) {...r},
    ],
    ...?PlatformMockDb.settingsUpdate,
  };

  @override
  Future<Map<String, dynamic>> getSettings() async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return _response();
  }

  @override
  Future<Map<String, dynamic>> saveSettings(
    List<Map<String, dynamic>> rows,
  ) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final stored = PlatformMockDb.settings();
    for (final row in rows) {
      final existing = stored.where((r) => r['key'] == row['key']);
      if (existing.isEmpty) {
        stored.add({...row});
      } else {
        existing.first['value'] = row['value'];
      }
    }
    PlatformMockDb.markSettingsUpdated(_now);
    PlatformMockDb.logPlatform('platform.settings_updated', [
      'Plataforma',
    ], _now);
    return _response();
  }
}
