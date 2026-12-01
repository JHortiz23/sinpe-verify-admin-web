import 'package:sinpe_verify_admin_web/core/entities/license.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/email_address.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/legal_id.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/phone_number.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/username.dart';

/// Paso 1 · Datos del negocio.
class CompanyBusinessDraft {
  final String tradeName;
  final String legalName;
  final LegalId legalId;
  final PhoneNumber? phone;
  final EmailAddress? email;
  final String? address;

  const CompanyBusinessDraft({
    required this.tradeName,
    required this.legalName,
    required this.legalId,
    this.phone,
    this.email,
    this.address,
  });
}

/// Por qué no se puede guardar la licencia del paso 2.
enum LicenseDraftError { endBeforeStart, endInPast, invalidLimits }

/// Paso 2 · Licencia.
class CompanyLicenseDraft {
  final LicensePlan plan;

  /// Fechas en UTC (inicio y fin del día en Costa Rica los define el servidor).
  final DateTime startsAt;
  final DateTime endsAt;
  final int maxUsers;
  final int maxLocations;

  const CompanyLicenseDraft({
    required this.plan,
    required this.startsAt,
    required this.endsAt,
    required this.maxUsers,
    required this.maxLocations,
  });

  /// Reglas del SPEC / prototipo: vencimiento posterior al inicio y futuro;
  /// al menos 1 usuario y 1 local. Nulo si todo está bien.
  static LicenseDraftError? validate({
    required DateTime startsAt,
    required DateTime endsAt,
    required int? maxUsers,
    required int? maxLocations,
    required DateTime today,
  }) {
    DateTime day(DateTime d) => DateTime(d.year, d.month, d.day);
    if (!day(endsAt).isAfter(day(startsAt))) {
      return LicenseDraftError.endBeforeStart;
    }
    if (!day(endsAt).isAfter(day(today))) return LicenseDraftError.endInPast;
    if ((maxUsers ?? 0) < 1 || (maxLocations ?? 0) < 1) {
      return LicenseDraftError.invalidLimits;
    }
    return null;
  }
}

/// Paso 3 · Administrador inicial (rol `admin`, con contraseña temporal).
class InitialAdminDraft {
  final String fullName;
  final EmailAddress email;
  final Username username;

  const InitialAdminDraft({
    required this.fullName,
    required this.email,
    required this.username,
  });

  /// Usuario sugerido a partir del nombre: primer nombre en minúsculas, sin
  /// tildes ni caracteres inválidos ("Rosa Quirós" → "rosa").
  static String suggestUsername(String fullName) {
    const from = 'áéíóúüñ';
    const to = 'aeiouun';
    final first = fullName.trim().toLowerCase().split(RegExp(r'\s+')).first;
    final buffer = StringBuffer();
    for (final ch in first.split('')) {
      final i = from.indexOf(ch);
      final c = i >= 0 ? to[i] : ch;
      if (RegExp(r'[a-z0-9.]').hasMatch(c)) buffer.write(c);
    }
    return buffer.toString();
  }
}

/// Todo lo necesario para dar de alta una compañía (SPEC, flujo G).
class NewCompanyEntity {
  final CompanyBusinessDraft business;
  final CompanyLicenseDraft license;
  final InitialAdminDraft admin;

  const NewCompanyEntity({
    required this.business,
    required this.license,
    required this.admin,
  });
}
