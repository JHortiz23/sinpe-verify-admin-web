/// Teléfono de Costa Rica: 8 dígitos. Se guarda solo con dígitos
/// (`22220000`) y se muestra como `2222-0000`.
class PhoneNumber {
  final String value;

  const PhoneNumber._(this.value);

  /// Acepta espacios y guiones (`2222 0000`, `2222-0000`). Lanza
  /// [FormatException] si no quedan exactamente 8 dígitos.
  factory PhoneNumber(String raw) {
    final digits = normalize(raw);
    if (!isValid(digits)) {
      throw const FormatException('Invalid phone number');
    }
    return PhoneNumber._(digits);
  }

  static String normalize(String raw) => raw.replaceAll(RegExp(r'[\s-]'), '');

  static bool isValid(String raw) =>
      RegExp(r'^\d{8}$').hasMatch(normalize(raw));

  /// `2222-0000`.
  String get formatted => '${value.substring(0, 4)}-${value.substring(4)}';

  @override
  String toString() => 'PhoneNumber(***)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is PhoneNumber && value == other.value;

  @override
  int get hashCode => value.hashCode;
}
