/// Código de un elemento del menú tal como viene de la base (`snake_case`).
class MenuCode {
  final String value;

  MenuCode._(this.value);

  /// Crea un [MenuCode] o lanza [FormatException] si el formato es inválido.
  factory MenuCode(String raw) {
    final normalized = raw.trim();
    if (!isValid(normalized)) {
      throw FormatException('Invalid menu code: $raw');
    }
    return MenuCode._(normalized);
  }

  static final RegExp _pattern = RegExp(r'^[a-z][a-z0-9_]*$');

  static bool isValid(String raw) => _pattern.hasMatch(raw.trim());

  @override
  String toString() => value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is MenuCode && value == other.value;

  @override
  int get hashCode => value.hashCode;
}
