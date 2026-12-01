/// Cédula jurídica de una empresa costarricense. Formato del SPEC:
/// `3-101-123456` (1 + 3 + 6 dígitos separados por guiones).
class LegalId {
  final String value;

  const LegalId._(this.value);

  /// Acepta el número con o sin guiones (`3101123456` → `3-101-123456`).
  /// Lanza [FormatException] si no tiene 10 dígitos.
  factory LegalId(String raw) {
    final normalized = normalize(raw);
    if (!isValid(normalized)) {
      throw const FormatException('Invalid legal id');
    }
    return LegalId._(normalized);
  }

  static final RegExp _pattern = RegExp(r'^\d-\d{3}-\d{6}$');

  /// Pone los guiones si vienen solo dígitos.
  static String normalize(String raw) {
    final trimmed = raw.trim();
    final digits = trimmed.replaceAll(RegExp(r'[\s-]'), '');
    if (RegExp(r'^\d{10}$').hasMatch(digits)) {
      return '${digits[0]}-${digits.substring(1, 4)}-${digits.substring(4)}';
    }
    return trimmed;
  }

  static bool isValid(String raw) => _pattern.hasMatch(normalize(raw));

  @override
  String toString() => value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is LegalId && value == other.value;

  @override
  int get hashCode => value.hashCode;
}
