import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/email_address.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/username.dart';

/// Administrador o empleado de un comercio, visto por el Super Admin.
class PlatformUserEntity {
  final String id;
  final String fullName;
  final String email;
  final String username;

  /// `admin` o `employee` (el Super Admin no aparece en esta pantalla).
  final UserRole role;
  final String companyId;
  final String companyName;
  final bool isActive;

  /// Tiene contraseña temporal sin cambiar (recién creado o restablecido).
  final bool mustChangePassword;
  final DateTime? lastAccessAt;

  const PlatformUserEntity({
    required this.id,
    required this.fullName,
    required this.email,
    required this.username,
    required this.role,
    required this.companyId,
    required this.companyName,
    required this.isActive,
    required this.mustChangePassword,
    required this.lastAccessAt,
  });

  String get initials {
    final parts = fullName
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty);
    return parts.take(2).map((p) => p[0].toUpperCase()).join();
  }

  String get firstName => fullName.trim().split(RegExp(r'\s+')).first;
}

/// Resultado del listado: los usuarios que cumplen el filtro y cuántos hay
/// de cada rol en toda la plataforma (contadores de las pestañas).
class PlatformUserListEntity {
  final List<PlatformUserEntity> items;
  final int adminsCount;
  final int employeesCount;

  const PlatformUserListEntity({
    required this.items,
    required this.adminsCount,
    required this.employeesCount,
  });
}

/// Compañía que se puede asignar a un usuario (selector del formulario).
class CompanyOptionEntity {
  final String id;
  final String name;

  const CompanyOptionEntity({required this.id, required this.name});
}

/// Datos para crear un usuario o guardar los cambios de uno existente.
/// Cambiar [companyId] reasigna el usuario a otra compañía.
class PlatformUserDraft {
  final String fullName;
  final EmailAddress email;
  final Username username;
  final String companyId;
  final UserRole role;

  const PlatformUserDraft({
    required this.fullName,
    required this.email,
    required this.username,
    required this.companyId,
    required this.role,
  });
}
