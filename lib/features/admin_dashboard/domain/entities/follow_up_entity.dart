/// Planes de licencia (`licenses.plan`).
enum LicensePlan {
  basic,
  pro,
  enterprise;

  static LicensePlan? fromDb(String? value) => switch (value) {
    'basic' => LicensePlan.basic,
    'pro' => LicensePlan.pro,
    'enterprise' => LicensePlan.enterprise,
    _ => null,
  };
}

/// Estados de licencia que impiden el ingreso (`licenses.status`).
enum InactiveLicenseStatus {
  expired,
  cancelled;

  static InactiveLicenseStatus? fromDb(String? value) => switch (value) {
    'expired' => InactiveLicenseStatus.expired,
    'cancelled' => InactiveLicenseStatus.cancelled,
    _ => null,
  };
}

/// Estados de una conexión bancaria con problemas (`bank_connections.status`,
/// más `not_connected` cuando el local no tiene conexión activa).
enum BankConnectionIssue {
  expired,
  disconnected,
  syncError,
  notConnected;

  static BankConnectionIssue? fromDb(String? value) => switch (value) {
    'expired' => BankConnectionIssue.expired,
    'disconnected' => BankConnectionIssue.disconnected,
    'sync_error' => BankConnectionIssue.syncError,
    'not_connected' => BankConnectionIssue.notConnected,
    _ => null,
  };
}

/// Qué tan urgente es un seguimiento: define el color del indicador.
enum FollowUpSeverity { warning, critical }

/// Compañía que requiere seguimiento del Super Admin
/// (licencias por vencer o vencidas, conexiones bancarias caídas).
sealed class FollowUpEntity {
  final String companyId;
  final String companyName;

  const FollowUpEntity({required this.companyId, required this.companyName});

  FollowUpSeverity get severity;
}

/// Licencia que vence en los próximos 30 días.
class LicenseExpiringFollowUp extends FollowUpEntity {
  final LicensePlan plan;
  final DateTime endsAt;
  final int daysRemaining;

  const LicenseExpiringFollowUp({
    required super.companyId,
    required super.companyName,
    required this.plan,
    required this.endsAt,
    required this.daysRemaining,
  });

  @override
  FollowUpSeverity get severity => FollowUpSeverity.warning;
}

/// Licencia vencida o cancelada: los usuarios de la compañía no pueden ingresar.
class LicenseInactiveFollowUp extends FollowUpEntity {
  final InactiveLicenseStatus status;

  const LicenseInactiveFollowUp({
    required super.companyId,
    required super.companyName,
    required this.status,
  });

  @override
  FollowUpSeverity get severity => FollowUpSeverity.critical;
}

/// Conexión bancaria con problemas: los pagos de ese local no se verifican.
class BankConnectionFollowUp extends FollowUpEntity {
  final BankConnectionIssue issue;

  const BankConnectionFollowUp({
    required super.companyId,
    required super.companyName,
    required this.issue,
  });

  /// Un error de sincronización puede resolverse solo; lo demás requiere acción.
  @override
  FollowUpSeverity get severity => issue == BankConnectionIssue.syncError
      ? FollowUpSeverity.warning
      : FollowUpSeverity.critical;
}
