/// Acción de auditoría tal como viene de la base (`audit_logs.action`), con
/// formato `entidad.verbo` en `snake_case`: `company.created`, `auth.login`…
/// La UI la traduce; si no conoce el código, muestra un texto genérico.
class AuditAction {
  final String value;

  const AuditAction._(this.value);

  /// Crea una [AuditAction] o lanza [FormatException] si el formato es inválido.
  factory AuditAction(String raw) {
    final normalized = raw.trim();
    if (!isValid(normalized)) {
      throw FormatException('Invalid audit action: $raw');
    }
    return AuditAction._(normalized);
  }

  static final RegExp _pattern = RegExp(
    r'^[a-z][a-z0-9_]*(\.[a-z][a-z0-9_]*)+$',
  );

  static bool isValid(String raw) => _pattern.hasMatch(raw.trim());

  // Acciones de plataforma conocidas (SPEC: "Actividad (auditoría de plataforma)").
  static const login = AuditAction._('auth.login');
  static const companyCreated = AuditAction._('company.created');
  static const companySuspended = AuditAction._('company.suspended');
  static const companyReactivated = AuditAction._('company.reactivated');
  static const accessRevoked = AuditAction._('company.access_revoked');
  static const userCreated = AuditAction._('user.created');
  static const passwordReset = AuditAction._('user.password_reset');
  static const licenseUpdated = AuditAction._('license.updated');
  static const licenseExpired = AuditAction._('license.expired');
  static const licenseRenewed = AuditAction._('license.renewed');
  static const licenseCancelled = AuditAction._('license.cancelled');
  static const userUpdated = AuditAction._('user.updated');
  static const sessionsRevoked = AuditAction._('user.sessions_revoked');
  static const userActivated = AuditAction._('user.activated');
  static const userDeactivated = AuditAction._('user.deactivated');
  static const settingsUpdated = AuditAction._('platform.settings_updated');
  static const bankReconnectRequested = AuditAction._(
    'bank.reconnect_requested',
  );

  @override
  String toString() => value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is AuditAction && value == other.value;

  @override
  int get hashCode => value.hashCode;
}
