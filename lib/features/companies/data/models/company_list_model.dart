import 'package:sinpe_verify_admin_web/features/companies/data/models/company_model.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_list_entity.dart';

class CompanyListModel {
  final List<CompanyModel> items;
  final int totalCount;
  final int activeCount;

  const CompanyListModel({
    required this.items,
    required this.totalCount,
    required this.activeCount,
  });

  factory CompanyListModel.fromJson(Map<String, dynamic> json) =>
      CompanyListModel(
        items: (json['items'] as List<dynamic>? ?? const [])
            .cast<Map<String, dynamic>>()
            .map(CompanyModel.fromJson)
            .toList(),
        totalCount: (json['total_count'] as num?)?.toInt() ?? 0,
        activeCount: (json['active_count'] as num?)?.toInt() ?? 0,
      );

  CompanyListEntity toEntity() => CompanyListEntity(
    items: [for (final c in items) ?c.toEntity()],
    totalCount: totalCount,
    activeCount: activeCount,
  );
}
