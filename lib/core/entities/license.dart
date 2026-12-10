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

  String get dbValue => name;

  /// Límites sugeridos al elegir el plan (se pueden ajustar).
  int get defaultMaxUsers => switch (this) {
    LicensePlan.basic => 3,
    LicensePlan.pro => 8,
    LicensePlan.enterprise => 15,
  };

  int get defaultMaxLocations => switch (this) {
    LicensePlan.basic => 1,
    LicensePlan.pro => 3,
    LicensePlan.enterprise => 10,
  };
}

/// Estados de licencia (`licenses.status`).
enum LicenseStatus {
  active,
  suspended,
  expired,
  cancelled;

  static LicenseStatus? fromDb(String? value) => switch (value) {
    'active' => LicenseStatus.active,
    'suspended' => LicenseStatus.suspended,
    'expired' => LicenseStatus.expired,
    'cancelled' => LicenseStatus.cancelled,
    _ => null,
  };

  /// Vencida o cancelada: los usuarios de la compañía no pueden ingresar.
  bool get blocksAccess =>
      this == LicenseStatus.expired || this == LicenseStatus.cancelled;

  /// Licencia activa que vence en 30 días o menos: se resalta
  /// (SPEC: Licencias). [daysRemaining]: ver `AppFormatters.daysUntil`.
  bool expiresSoon(int daysRemaining) =>
      this == LicenseStatus.active && daysRemaining >= 0 && daysRemaining <= 30;
}
