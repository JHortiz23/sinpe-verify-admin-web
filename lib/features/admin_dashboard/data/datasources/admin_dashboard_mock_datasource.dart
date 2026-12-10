import 'package:sinpe_verify_admin_web/core/mock/platform_mock_db.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/data/models/admin_dashboard_model.dart';

abstract interface class AdminDashboardDataSource {
  /// Respuesta del endpoint del dashboard de plataforma: `stats`,
  /// `follow_ups` y `recent_activity`.
  Future<AdminDashboardModel> getDashboard();
}

/// Datos de prueba tomados del prototipo. Las fechas se calculan respecto a
/// hoy para que "vence en N días" y "Hoy 10:46" se vean reales.
///
/// Se reemplazará por un datasource remoto con la misma forma de JSON.
class AdminDashboardMockDataSource implements AdminDashboardDataSource {
  const AdminDashboardMockDataSource({this.now});

  /// Momento de referencia (para pruebas). Por defecto, ahora.
  final DateTime Function()? now;

  /// Costa Rica: UTC-6 todo el año.
  static const Duration _costaRicaOffset = Duration(hours: 6);

  @override
  Future<AdminDashboardModel> getDashboard() async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    return AdminDashboardModel.fromJson(
      _response((now ?? DateTime.now)().toUtc()),
    );
  }

  static Map<String, dynamic> _response(DateTime nowUtc) {
    // Medianoche de hoy en Costa Rica, expresada en UTC.
    final crNow = nowUtc.subtract(_costaRicaOffset);
    final crMidnightUtc = DateTime.utc(
      crNow.year,
      crNow.month,
      crNow.day,
    ).add(_costaRicaOffset);

    String at(int daysAgo, int hour, int minute) => crMidnightUtc
        .subtract(Duration(days: daysAgo))
        .add(Duration(hours: hour, minutes: minute))
        .toIso8601String();
    String inDays(int days) =>
        crMidnightUtc.add(Duration(days: days)).toIso8601String();

    return {
      'stats': {
        'companies_total': 6,
        'companies_active': 5,
        'companies_suspended': 1,
        'users_active': 10,
        'transactions_total': 15077,
        'companies_new_this_month': 1,
        'licenses_expiring_30d': 2,
        'companies_bank_down': 2,
      },
      'follow_ups': [
        {
          'type': 'license_expiring',
          'company_id': 'co-05',
          'company_name': 'Café Montaña',
          'license_plan': 'enterprise',
          'license_ends_at': inDays(12),
          'days_remaining': 12,
        },
        {
          'type': 'license_expiring',
          'company_id': 'co-06',
          'company_name': 'Salón Bella Vista',
          'license_plan': 'basic',
          'license_ends_at': inDays(28),
          'days_remaining': 28,
        },
        {
          'type': 'bank_connection',
          'company_id': 'co-04',
          'company_name': 'Farmacia San Rafael',
          'bank_status': 'expired',
        },
        {
          'type': 'bank_connection',
          'company_id': 'co-05',
          'company_name': 'Café Montaña',
          'bank_status': 'sync_error',
        },
        {
          'type': 'license_inactive',
          'company_id': 'co-04',
          'company_name': 'Farmacia San Rafael',
          'license_status': 'expired',
        },
      ],
      // La misma auditoría que muestra la pantalla Actividad.
      'recent_activity': [
        for (final e in PlatformMockDb.auditLog(nowUtc).take(7))
          {
            'id': e['id'],
            'action': e['action'],
            'actor_name': e['actor_name'],
            'detail': e['detail'],
            'created_at': e['created_at'],
          },
      ],
    };
  }
}
