import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';

/// Fila de `users` (con el nombre de la compañía) tal como vendrá de la base.
class AppUserModel {
  final String id;
  final String username;
  final String fullName;
  final String role;
  final String? companyName;
  final bool mustChangePassword;
  final bool permHistory;
  final bool permReports;
  final bool permCustomers;
  final bool permNotes;

  const AppUserModel({
    required this.id,
    required this.username,
    required this.fullName,
    required this.role,
    this.companyName,
    this.mustChangePassword = false,
    this.permHistory = true,
    this.permReports = true,
    this.permCustomers = true,
    this.permNotes = true,
  });

  factory AppUserModel.fromJson(Map<String, dynamic> json) => AppUserModel(
        id: json['id'] as String,
        username: json['username'] as String,
        fullName: json['full_name'] as String,
        role: json['role'] as String,
        companyName: json['company_name'] as String?,
        mustChangePassword: json['must_change_password'] as bool? ?? false,
        permHistory: json['perm_history'] as bool? ?? true,
        permReports: json['perm_reports'] as bool? ?? true,
        permCustomers: json['perm_customers'] as bool? ?? true,
        permNotes: json['perm_notes'] as bool? ?? true,
      );

  AppUser toEntity() => AppUser(
        id: id,
        username: username,
        fullName: fullName,
        role: UserRole.fromDb(role),
        companyName: companyName,
        mustChangePassword: mustChangePassword,
        permissions: UserPermissions(
          history: permHistory,
          reports: permReports,
          customers: permCustomers,
          notes: permNotes,
        ),
      );
}
