import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_entity.dart';

/// Resultado del listado: las compañías que cumplen el filtro y los totales
/// de la plataforma (no dependen del filtro), para "6 compañías · 5 activas".
class CompanyListEntity {
  final List<CompanyEntity> items;
  final int totalCount;
  final int activeCount;

  const CompanyListEntity({
    required this.items,
    required this.totalCount,
    required this.activeCount,
  });
}
