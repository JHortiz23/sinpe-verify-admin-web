import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:sinpe_verify_admin_web/core/utils/formatters.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es');
    await initializeDateFormatting('en');
  });

  test('cantidades con separador de miles según idioma', () {
    expect(AppFormatters.count(15077, 'es'), '15.077');
    expect(AppFormatters.count(15077, 'en'), '15,077');
    expect(AppFormatters.count(6, 'es'), '6');
  });

  test('fechas en hora de Costa Rica (UTC-6)', () {
    final utc = DateTime.utc(2026, 11, 20, 22, 0); // 16:00 en Costa Rica
    expect(AppFormatters.time(utc, 'es'), '16:00');
    expect(AppFormatters.shortDateTime(utc, 'es'), '20 nov 16:00');
  });

  test('el día cambia a medianoche de Costa Rica, no a la de UTC', () {
    final lateNight = DateTime.utc(2026, 12, 1, 5, 0); // 30 nov 23:00 en CR
    final morning = DateTime.utc(2026, 11, 30, 15, 0); // 30 nov 09:00 en CR
    expect(AppFormatters.isSameCostaRicaDay(lateNight, morning), isTrue);
    expect(AppFormatters.shortDate(lateNight, 'es'), '30 nov');
  });
}
