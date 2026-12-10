import 'package:sinpe_verify_admin_web/core/mock/platform_mock_db.dart';
import 'package:sinpe_verify_admin_web/features/platform_activity/data/models/audit_log_model.dart';

abstract interface class PlatformActivityDataSource {
  /// Auditoría de plataforma, la más reciente primero. [action] nulo =
  /// todas. Devuelve `items`, `total` (con el filtro) y `actions` (todas
  /// las acciones que existen, para los filtros).
  Future<AuditLogPageModel> getActivity({
    String? action,
    required int offset,
    required int limit,
  });
}

/// Auditoría leída de [PlatformMockDb]: la misma que muestran el dashboard y
/// el detalle de cada compañía, y a la que se suman las acciones que se
/// hacen en las otras pantallas.
///
/// Se reemplazará por un datasource remoto con la misma forma de JSON.
class PlatformActivityMockDataSource implements PlatformActivityDataSource {
  const PlatformActivityMockDataSource({this.now});

  /// Momento de referencia (para pruebas). Por defecto, ahora.
  final DateTime Function()? now;

  @override
  Future<AuditLogPageModel> getActivity({
    String? action,
    required int offset,
    required int limit,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    final all = PlatformMockDb.auditLog((now ?? DateTime.now)().toUtc());

    // Acciones en el orden en que aparecen (la más reciente primero).
    final actions = <String>[];
    for (final e in all) {
      final a = e['action'] as String;
      if (!actions.contains(a)) actions.add(a);
    }

    final filtered = action == null
        ? all
        : all.where((e) => e['action'] == action).toList();
    return AuditLogPageModel.fromJson({
      'items': filtered.skip(offset).take(limit).toList(),
      'total': filtered.length,
      'actions': actions,
    });
  }
}
