import 'package:sinpe_verify_admin_web/core/entities/bank_connection_status.dart';
import 'package:sinpe_verify_admin_web/core/entities/license.dart';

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
  /// `expired` o `cancelled`.
  final LicenseStatus status;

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
  final BankConnectionStatus issue;

  const BankConnectionFollowUp({
    required super.companyId,
    required super.companyName,
    required this.issue,
  });

  @override
  FollowUpSeverity get severity =>
      issue.isCritical ? FollowUpSeverity.critical : FollowUpSeverity.warning;
}
