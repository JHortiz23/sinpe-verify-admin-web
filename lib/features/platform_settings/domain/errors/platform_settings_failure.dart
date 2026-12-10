sealed class PlatformSettingsFailure implements Exception {
  final String message;
  const PlatformSettingsFailure(this.message);

  @override
  String toString() => '$runtimeType: $message';
}

/// No se pudo obtener la configuración.
class PlatformSettingsLoadFailure extends PlatformSettingsFailure {
  const PlatformSettingsLoadFailure([
    super.message = 'Could not load the platform settings',
  ]);
}

/// No se pudo guardar la configuración.
class PlatformSettingsSaveFailure extends PlatformSettingsFailure {
  const PlatformSettingsSaveFailure([
    super.message = 'Could not save the platform settings',
  ]);
}
