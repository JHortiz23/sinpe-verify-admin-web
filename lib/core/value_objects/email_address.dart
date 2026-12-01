/// Correo electrónico. Regla del SPEC: formato válido. Se guarda en minúsculas.
class EmailAddress {
  final String value;

  const EmailAddress._(this.value);

  /// Crea un [EmailAddress] normalizado o lanza [FormatException] si es inválido.
  factory EmailAddress(String raw) {
    final normalized = normalize(raw);
    if (!isValid(normalized)) {
      throw const FormatException('Invalid email format');
    }
    return EmailAddress._(normalized);
  }

  // Algo@algo.dominio, sin espacios. La verificación real es enviar un correo.
  static final RegExp _pattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]{2,}$');

  static String normalize(String raw) => raw.trim().toLowerCase();

  static bool isValid(String raw) => _pattern.hasMatch(normalize(raw));

  @override
  String toString() => 'EmailAddress(***)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is EmailAddress && value == other.value;

  @override
  int get hashCode => value.hashCode;
}
