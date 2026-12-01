/// Métricas agregadas de la plataforma (tarjetas superiores del dashboard).
/// El Super Admin solo ve conteos, nunca datos personales (SPEC R6).
class PlatformStatsEntity {
  final int companiesTotal;
  final int companiesActive;
  final int companiesSuspended;
  final int usersActive;
  final int transactionsTotal;
  final int companiesNewThisMonth;

  /// Licencias que vencen en los próximos 30 días.
  final int licensesExpiringSoon;

  /// Compañías activas con al menos un local con la conexión bancaria caída.
  final int companiesBankDown;

  const PlatformStatsEntity({
    required this.companiesTotal,
    required this.companiesActive,
    required this.companiesSuspended,
    required this.usersActive,
    required this.transactionsTotal,
    required this.companiesNewThisMonth,
    required this.licensesExpiringSoon,
    required this.companiesBankDown,
  });
}
