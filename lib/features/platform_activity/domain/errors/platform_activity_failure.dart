sealed class PlatformActivityFailure implements Exception {
  final String message;
  const PlatformActivityFailure(this.message);

  @override
  String toString() => '$runtimeType: $message';
}

/// No se pudo obtener la auditoría (ej. error de red).
class PlatformActivityLoadFailure extends PlatformActivityFailure {
  const PlatformActivityLoadFailure([
    super.message = 'Could not load the platform activity',
  ]);
}
