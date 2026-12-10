/// Días de anticipación para avisar el vencimiento de una licencia
/// (`expiry_warning_days`): entero entre [min] y [max].
class ExpiryWarningDays {
  final int value;

  const ExpiryWarningDays._(this.value);

  static const int min = 1;
  static const int max = 90;

  /// Lanza [FormatException] si no es un entero entre [min] y [max].
  factory ExpiryWarningDays(int raw) {
    if (!isValid(raw)) throw FormatException('Invalid warning days: $raw');
    return ExpiryWarningDays._(raw);
  }

  static bool isValid(int? raw) => raw != null && raw >= min && raw <= max;

  /// Desde texto del formulario; nulo si no es válido.
  static ExpiryWarningDays? tryParse(String text) {
    final n = int.tryParse(text.trim());
    return isValid(n) ? ExpiryWarningDays._(n!) : null;
  }

  @override
  String toString() => '$value';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ExpiryWarningDays && value == other.value;

  @override
  int get hashCode => value.hashCode;
}
