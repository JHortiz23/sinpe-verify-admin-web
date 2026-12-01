/// Texto para buscar compañías por nombre o ID (ej. "café", "SV-0142").
///
/// Se normaliza (espacios de más) y se limita a [maxLength] caracteres.
/// Vacío = sin búsqueda.
class CompanySearchQuery {
  final String value;

  const CompanySearchQuery._(this.value);

  static const int maxLength = 80;
  static const CompanySearchQuery empty = CompanySearchQuery._('');

  /// Nunca lanza: cualquier texto se normaliza a una búsqueda válida.
  factory CompanySearchQuery(String? raw) {
    final normalized = (raw ?? '').trim().replaceAll(RegExp(r'\s+'), ' ');
    if (normalized.isEmpty) return empty;
    return CompanySearchQuery._(
      normalized.length > maxLength
          ? normalized.substring(0, maxLength)
          : normalized,
    );
  }

  static bool isValid(String raw) => raw.trim().length <= maxLength;

  bool get isEmpty => value.isEmpty;

  @override
  String toString() => value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CompanySearchQuery && value == other.value;

  @override
  int get hashCode => value.hashCode;
}
