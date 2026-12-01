import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/core/entities/bank_connection_status.dart';
import 'package:sinpe_verify_admin_web/core/entities/platform_activity_entity.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/audit_action.dart';
import 'package:sinpe_verify_admin_web/features/companies/data/models/company_model.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_detail_entity.dart';

/// Respuesta del detalle: los campos del listado ([CompanyModel]) más
/// licencia, métricas, `users`, `locations` y `activity`.
class CompanyDetailModel {
  final CompanyModel company;
  final DateTime createdAt;
  final DateTime licenseStartsAt;
  final int maxUsers;
  final int maxLocations;
  final int transactionsTotal;
  final int customersTotal;
  final List<Map<String, dynamic>> users;
  final List<Map<String, dynamic>> locations;
  final List<Map<String, dynamic>> activity;

  const CompanyDetailModel({
    required this.company,
    required this.createdAt,
    required this.licenseStartsAt,
    required this.maxUsers,
    required this.maxLocations,
    required this.transactionsTotal,
    required this.customersTotal,
    required this.users,
    required this.locations,
    required this.activity,
  });

  factory CompanyDetailModel.fromJson(Map<String, dynamic> json) {
    List<Map<String, dynamic>> list(String key) =>
        (json[key] as List<dynamic>? ?? const []).cast<Map<String, dynamic>>();
    int count(String key) => (json[key] as num?)?.toInt() ?? 0;

    return CompanyDetailModel(
      company: CompanyModel.fromJson(json),
      createdAt: DateTime.parse(json['created_at'] as String).toUtc(),
      licenseStartsAt: DateTime.parse(json['license_starts_at'] as String)
          .toUtc(),
      maxUsers: count('max_users'),
      maxLocations: count('max_locations'),
      transactionsTotal: count('transactions_total'),
      customersTotal: count('customers_total'),
      users: list('users'),
      locations: list('locations'),
      activity: list('activity'),
    );
  }

  /// Nulo si los datos principales de la compañía no se reconocen. Los
  /// usuarios, locales o registros que no se reconocen se omiten.
  CompanyDetailEntity? toEntity() {
    final entity = company.toEntity();
    if (entity == null) return null;

    final activityEntities = [for (final a in activity) ?_activity(a)]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return CompanyDetailEntity(
      company: entity,
      createdAt: createdAt,
      licenseStartsAt: licenseStartsAt,
      maxUsers: maxUsers,
      maxLocations: maxLocations,
      transactionsTotal: transactionsTotal,
      customersTotal: customersTotal,
      users: [for (final u in users) ?_user(u)],
      locations: [for (final l in locations) ?_location(l)],
      activity: activityEntities,
    );
  }

  static DateTime? _date(Object? value) =>
      value == null ? null : DateTime.parse(value as String).toUtc();

  static CompanyUserEntity? _user(Map<String, dynamic> json) {
    final role = switch (json['role']) {
      'admin' => UserRole.admin,
      'employee' => UserRole.employee,
      _ => null,
    };
    if (role == null) return null;
    return CompanyUserEntity(
      id: json['id'] as String,
      fullName: json['full_name'] as String,
      username: json['username'] as String,
      role: role,
      isActive: json['status'] == 'active',
      mustChangePassword: json['must_change_password'] as bool? ?? false,
      lastAccessAt: _date(json['last_access_at']),
    );
  }

  static CompanyLocationEntity? _location(Map<String, dynamic> json) {
    final status = BankConnectionStatus.fromDb(json['bank_status'] as String?);
    if (status == null) return null;
    return CompanyLocationEntity(
      id: json['id'] as String,
      name: json['name'] as String,
      sinpeNumber: json['sinpe_number'] as String?,
      bankEmail: json['bank_email'] as String?,
      bankName: json['bank_name'] as String?,
      bankStatus: status,
      lastSyncAt: _date(json['last_sync_at']),
    );
  }

  static PlatformActivityEntity? _activity(Map<String, dynamic> json) {
    final action = json['action'] as String;
    if (!AuditAction.isValid(action)) return null;
    return PlatformActivityEntity(
      id: json['id'] as String,
      action: AuditAction(action),
      actorName: json['actor_name'] as String?,
      details: [
        for (final d in (json['detail'] as List<dynamic>? ?? const []))
          if (d is String && d.trim().isNotEmpty) d,
      ],
      createdAt: DateTime.parse(json['created_at'] as String).toUtc(),
    );
  }
}
