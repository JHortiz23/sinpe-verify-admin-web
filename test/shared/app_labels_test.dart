import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations_es.dart';
import 'package:sinpe_verify_admin_web/shared/labels/app_labels.dart';

void main() {
  final l10n = AppLocalizationsEs();
  final now = DateTime.utc(2026, 11, 30, 16, 50); // 30 nov 10:50 en Costa Rica

  setUpAll(() => initializeDateFormatting('es'));

  String rel(DateTime date) => AppLabels.relativeTime(l10n, date, now, 'es');

  test('tiempo relativo', () {
    expect(rel(now.subtract(const Duration(seconds: 20))), 'Ahora');
    expect(rel(now.subtract(const Duration(minutes: 3))), 'Hace 3 min');
    expect(rel(DateTime.utc(2026, 11, 30, 13, 10)), 'Hoy 07:10');
    expect(rel(DateTime.utc(2026, 11, 29, 18, 0)), 'Ayer 12:00');
    expect(rel(DateTime.utc(2026, 11, 2, 21, 40)), '2 nov');
  });

  test('la fecha corta muestra el año solo si no es el actual', () {
    expect(
      AppLabels.shortDate(DateTime.utc(2026, 12, 5, 5, 0), now, 'es'),
      '4 dic',
    );
    expect(
      AppLabels.shortDate(DateTime.utc(2027, 3, 15, 18, 0), now, 'es'),
      '15 mar 2027',
    );
  });
}
