import 'package:intl/intl.dart';

/// Formatos de fechas y cifras de la app. No formatear a mano en los widgets.
///
/// Las fechas se guardan en UTC y se muestran en hora de Costa Rica
/// (`America/Costa_Rica`: UTC-6 todo el año, sin horario de verano).
abstract final class AppFormatters {
  static const Duration _costaRicaOffset = Duration(hours: -6);

  /// Hora local de Costa Rica de una fecha UTC. El resultado conserva la
  /// bandera UTC solo para que `DateFormat` muestre sus campos tal cual.
  static DateTime toCostaRica(DateTime date) =>
      date.toUtc().add(_costaRicaOffset);

  /// Días calendario de Costa Rica desde [now] hasta [date] (negativo si
  /// ya pasó). Ej. vence mañana a cualquier hora = 1.
  static int daysUntil(DateTime date, DateTime now) {
    DateTime day(DateTime d) {
      final cr = toCostaRica(d);
      return DateTime.utc(cr.year, cr.month, cr.day);
    }

    return day(date).difference(day(now)).inDays;
  }

  /// Si dos fechas caen el mismo día en Costa Rica.
  static bool isSameCostaRicaDay(DateTime a, DateTime b) {
    final x = toCostaRica(a);
    final y = toCostaRica(b);
    return x.year == y.year && x.month == y.month && x.day == y.day;
  }

  /// Cantidad entera con separador de miles: `15.077` (es) / `15,077` (en).
  static String count(int value, String locale) =>
      NumberFormat('#,##0', locale).format(value);

  /// Día y mes corto: `4 dic`.
  static String shortDate(DateTime date, String locale) =>
      DateFormat('d MMM', locale).format(toCostaRica(date)).replaceAll('.', '');

  /// Fecha con año: `12 mar 2026`.
  static String mediumDate(DateTime date, String locale) => DateFormat(
    'd MMM y',
    locale,
  ).format(toCostaRica(date)).replaceAll('.', '');

  /// Hora en 24 h: `16:00`.
  static String time(DateTime date, String locale) =>
      DateFormat('HH:mm', locale).format(toCostaRica(date));

  /// Fecha corta con hora: `20 nov 16:00`.
  static String shortDateTime(DateTime date, String locale) =>
      '${shortDate(date, locale)} ${time(date, locale)}';

  /// Fecha con un patrón de `DateFormat` (ej. el que define cada idioma en
  /// los `.arb`).
  static String pattern(DateTime date, String pattern, String locale) =>
      DateFormat(pattern, locale).format(toCostaRica(date));
}
