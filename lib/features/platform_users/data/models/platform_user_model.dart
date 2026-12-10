import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/entities/platform_user_entity.dart';

class PlatformUserModel {
  final String id;
  final String fullName;
  final String email;
  final String username;
  final String role;
  final String status;
  final bool mustChangePassword;
  final DateTime? lastAccessAt;
  final String companyId;
  final String companyName;

  const PlatformUserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.username,
    required this.role,
    required this.status,
    required this.mustChangePassword,
    required this.lastAccessAt,
    required this.companyId,
    required this.companyName,
  });

  factory PlatformUserModel.fromJson(Map<String, dynamic> json) =>
      PlatformUserModel(
        id: json['id'] as String,
        fullName: json['full_name'] as String,
        email: json['email'] as String? ?? '',
        username: json['username'] as String,
        role: json['role'] as String,
        status: json['status'] as String,
        mustChangePassword: json['must_change_password'] as bool? ?? false,
        lastAccessAt: json['last_access_at'] == null
            ? null
            : DateTime.parse(json['last_access_at'] as String).toUtc(),
        companyId: json['company_id'] as String,
        companyName: json['company_name'] as String,
      );

  /// Nulo si el rol no es de comercio (la fila se omite).
  PlatformUserEntity? toEntity() {
    final userRole = switch (role) {
      'admin' => UserRole.admin,
      'employee' => UserRole.employee,
      _ => null,
    };
    if (userRole == null) return null;
    return PlatformUserEntity(
      id: id,
      fullName: fullName,
      email: email,
      username: username,
      role: userRole,
      companyId: companyId,
      companyName: companyName,
      isActive: status == 'active',
      mustChangePassword: mustChangePassword,
      lastAccessAt: lastAccessAt,
    );
  }
}

class PlatformUserListModel {
  final List<PlatformUserModel> items;
  final int adminsCount;
  final int employeesCount;

  const PlatformUserListModel({
    required this.items,
    required this.adminsCount,
    required this.employeesCount,
  });

  factory PlatformUserListModel.fromJson(Map<String, dynamic> json) =>
      PlatformUserListModel(
        items: (json['items'] as List<dynamic>? ?? const [])
            .cast<Map<String, dynamic>>()
            .map(PlatformUserModel.fromJson)
            .toList(),
        adminsCount: (json['admins_count'] as num?)?.toInt() ?? 0,
        employeesCount: (json['employees_count'] as num?)?.toInt() ?? 0,
      );

  PlatformUserListEntity toEntity() => PlatformUserListEntity(
    items: [for (final u in items) ?u.toEntity()],
    adminsCount: adminsCount,
    employeesCount: employeesCount,
  );
}
