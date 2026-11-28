import 'package:flutter_test/flutter_test.dart';
import 'package:sinpe_verify_admin_web/features/login/domain/value_objects/username.dart';

void main() {
  group('Username', () {
    test('normaliza a minúsculas y quita espacios', () {
      expect(Username('  Ana.Mora ').value, 'ana.mora');
    });

    test('acepta letras, números y punto', () {
      expect(Username.isValid('rocio.2026'), isTrue);
    });

    test('rechaza vacío y caracteres no permitidos', () {
      expect(Username.isValid(''), isFalse);
      expect(Username.isValid('ana_mora'), isFalse);
      expect(Username.isValid('ana mora'), isFalse);
      expect(() => Username('ana@mora'), throwsFormatException);
    });
  });
}
