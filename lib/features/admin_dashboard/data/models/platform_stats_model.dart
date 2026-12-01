import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/entities/platform_stats_entity.dart';

class PlatformStatsModel {
  final int companiesTotal;
  final int companiesActive;
  final int companiesSuspended;
  final int usersActive;
  final int transactionsTotal;
  final int companiesNewThisMonth;
  final int licensesExpiring30d;
  final int companiesBankDown;

  const PlatformStatsModel({
    required this.companiesTotal,
    required this.companiesActive,
    required this.companiesSuspended,
    required this.usersActive,
    required this.transactionsTotal,
    required this.companiesNewThisMonth,
    required this.licensesExpiring30d,
    required this.companiesBankDown,
  });

  factory PlatformStatsModel.fromJson(Map<String, dynamic> json) {
    int read(String key) => (json[key] as num?)?.toInt() ?? 0;
    return PlatformStatsModel(
      companiesTotal: read('companies_total'),
      companiesActive: read('companies_active'),
      companiesSuspended: read('companies_suspended'),
      usersActive: read('users_active'),
      transactionsTotal: read('transactions_total'),
      companiesNewThisMonth: read('companies_new_this_month'),
      licensesExpiring30d: read('licenses_expiring_30d'),
      companiesBankDown: read('companies_bank_down'),
    );
  }

  PlatformStatsEntity toEntity() => PlatformStatsEntity(
    companiesTotal: companiesTotal,
    companiesActive: companiesActive,
    companiesSuspended: companiesSuspended,
    usersActive: usersActive,
    transactionsTotal: transactionsTotal,
    companiesNewThisMonth: companiesNewThisMonth,
    licensesExpiringSoon: licensesExpiring30d,
    companiesBankDown: companiesBankDown,
  );
}
