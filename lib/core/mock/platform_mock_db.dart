import 'dart:math';

import 'package:sinpe_verify_admin_web/core/mock/platform_mock_seed.dart';

/// "Base de datos" en memoria del panel administrativo, compartida por los
/// datasources mock de varias features (compañías, usuarios…), para que un
/// cambio hecho en una pantalla se vea en las demás (ej. un usuario creado en
/// "Administradores y empleados" aparece en el detalle de su compañía).
///
/// Solo existe mientras no hay backend: al conectar Supabase se borra esta
/// carpeta y cada feature usa su datasource remoto.
abstract final class PlatformMockDb {
  static List<Map<String, dynamic>>? _companies;
  static List<Map<String, dynamic>>? _platformActivity;
  static List<Map<String, dynamic>>? _settings;
  static Map<String, dynamic>? _settingsUpdate;
  static int _nextNumber = 1000;

  /// Quién hace las acciones en el mock (el Super Admin de prueba). El
  /// servidor lo tomará de la sesión.
  static const String actorName = 'Marcela Vega';

  /// Usuarios de prueba del login (no pertenecen a una compañía del mock).
  static const Set<String> loginUsernames = {'superadmin', 'admin', 'empleado'};

  /// Compañías con sus usuarios, locales y auditoría. La primera vez se
  /// arman con fechas relativas a [nowUtc].
  static List<Map<String, dynamic>> companies(DateTime nowUtc) =>
      _companies ??= platformMockSeed(nowUtc);

  /// Vuelve a los datos iniciales (para pruebas).
  static void reset() {
    _companies = null;
    _platformActivity = null;
    _settings = null;
    _settingsUpdate = null;
  }

  /// Número correlativo para armar IDs nuevos (`co-1000`, `u-1001`…).
  static int nextNumber() => _nextNumber++;

  static List<Map<String, dynamic>> usersOf(Map<String, dynamic> company) =>
      (company['users'] as List).cast<Map<String, dynamic>>();

  /// Usuarios ya tomados en toda la plataforma (deben ser únicos).
  static Set<String> takenUsernames(DateTime nowUtc) => {
    ...loginUsernames,
    for (final c in companies(nowUtc))
      ...usersOf(c).map((u) => u['username'] as String),
  };

  /// Toda la auditoría de plataforma (`audit_logs`), la más reciente
  /// primero: la que no es de una compañía y la de cada compañía, con
  /// `company_id` y `company_name`.
  static List<Map<String, dynamic>> auditLog(DateTime nowUtc) {
    _platformActivity ??= platformActivitySeed(nowUtc);
    final entries = [
      for (final e in _platformActivity!)
        {...e, 'company_id': null, 'company_name': null},
      for (final c in companies(nowUtc))
        for (final e in (c['activity'] as List).cast<Map<String, dynamic>>())
          {...e, 'company_id': c['id'], 'company_name': c['name']},
    ];
    entries.sort(
      (a, b) =>
          (b['created_at'] as String).compareTo(a['created_at'] as String),
    );
    return entries;
  }

  /// Registra una acción en la auditoría de la compañía (SPEC R12).
  static void log(
    Map<String, dynamic> company,
    String action,
    List<String> detail,
    DateTime nowUtc,
  ) {
    (company['activity'] as List).add({
      'id': 'a-${nextNumber()}',
      'action': action,
      'actor_name': actorName,
      'detail': detail,
      'created_at': nowUtc.toIso8601String(),
    });
  }

  /// Registra una acción de plataforma que no es de una compañía (ej.
  /// cambiar la configuración).
  static void logPlatform(String action, List<String> detail, DateTime nowUtc) {
    _platformActivity ??= platformActivitySeed(nowUtc);
    _platformActivity!.add({
      'id': 'a-${nextNumber()}',
      'action': action,
      'actor_name': actorName,
      'detail': detail,
      'created_at': nowUtc.toIso8601String(),
    });
  }

  /// Filas de `platform_settings` (`key`, `value`).
  static List<Map<String, dynamic>> settings() =>
      _settings ??= platformSettingsSeed();

  /// Quién y cuándo cambió la configuración por última vez (nulo si nunca).
  static Map<String, dynamic>? get settingsUpdate => _settingsUpdate;

  static void markSettingsUpdated(DateTime nowUtc) => _settingsUpdate = {
    'updated_at': nowUtc.toIso8601String(),
    'updated_by': actorName,
  };

  /// Contraseña temporal como la del prototipo (`Sv4821!k`). La genera el
  /// servidor; se debe cambiar en el primer ingreso.
  static String temporaryPassword() {
    final random = Random.secure();
    const letters = 'abcdefghjkmnpqrstuvwxyz';
    final digits = 1000 + random.nextInt(9000);
    return 'Sv$digits!${letters[random.nextInt(letters.length)]}';
  }

  /// Minúsculas y sin tildes, para buscar "cafe" y encontrar "Café".
  static String fold(String text) {
    const from = 'áéíóúüñ';
    const to = 'aeiouun';
    final buffer = StringBuffer();
    for (final ch in text.trim().toLowerCase().split('')) {
      final i = from.indexOf(ch);
      buffer.write(i >= 0 ? to[i] : ch);
    }
    return buffer.toString();
  }
}
