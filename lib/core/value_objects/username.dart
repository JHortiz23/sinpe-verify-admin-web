/// Usuario de ingreso. Reglas del SPEC: minúsculas, letras, números y punto.
class Username {
  final String value;

  Username._(this.value);

  /// Crea un [Username] normalizado o lanza [FormatException] si es inválido.
  factory Username(String raw) {
    final normalized = normalize(raw);
    if (!isValid(normalized)) {
      throw const FormatException('Invalid username format');
    }
    return Username._(normalized);
  }

  static final RegExp _pattern = RegExp(r'^[a-z0-9.]+$');

  static String normalize(String raw) => raw.trim().toLowerCase();

  static bool isValid(String raw) => _pattern.hasMatch(normalize(raw));

  /// Usuario sugerido a partir del nombre: primer nombre en minúsculas, sin
  /// tildes ni caracteres inválidos ("Rosa Quirós" → "rosa").
  static String suggestFrom(String fullName) {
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

  @override
  String toString() => value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Username && value == other.value;

  @override
  int get hashCode => value.hashCode;
}
