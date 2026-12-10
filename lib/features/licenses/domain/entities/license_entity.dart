import 'package:sinpe_verify_admin_web/core/entities/license.dart';
import 'package:sinpe_verify_admin_web/core/utils/formatters.dart';

/// Licencia de una compañía (`licenses`), con el nombre de la compañía.
class LicenseEntity {
  final String companyId;
  final String companyName;
  final LicensePlan plan;
  final LicenseStatus status;

  /// Fechas en UTC.
  final DateTime startsAt;
  final DateTime endsAt;
  final int maxUsers;
  final int maxLocations;

  const LicenseEntity({
    required this.companyId,
    required this.companyName,
    required this.plan,
    required this.status,
    required this.startsAt,
    required this.endsAt,
    required this.maxUsers,
    required this.maxLocations,
  });

  /// Días calendario de Costa Rica hasta el vencimiento (negativo si venció).
  int daysRemaining(DateTime now) => AppFormatters.daysUntil(endsAt, now);

  /// Activa y vence en 30 días o menos: la fila se resalta.
  bool expiresSoon(DateTime now) => status.expiresSoon(daysRemaining(now));

  /// Vencimiento después de "Renovar 12 meses": se suma un año al
  /// vencimiento actual si sigue vigente; si ya venció o no está activa,
  /// desde hoy.
  DateTime renewedEndsAt(DateTime now) {
    final stillValid = status == LicenseStatus.active && endsAt.isAfter(now);
    final from = (stillValid ? endsAt : now).toUtc();
    return DateTime.utc(
      from.year + 1,
      from.month,
      from.day,
      from.hour,
      from.minute,
    );
  }
}
