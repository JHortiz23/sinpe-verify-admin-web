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
}
