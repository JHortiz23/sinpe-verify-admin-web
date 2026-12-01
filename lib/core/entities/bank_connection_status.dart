/// Estado de la conexión del correo bancario de un local
/// (`bank_connections.status`). `notConnected` = el local no tiene una
/// conexión activa ("Sin conectar").
///
/// En una compañía se muestra el peor estado entre sus locales configurados.
enum BankConnectionStatus {
  connected,
  syncError,
  expired,
  disconnected,
  notConnected;

  static BankConnectionStatus? fromDb(String? value) => switch (value) {
    'connected' => BankConnectionStatus.connected,
    'sync_error' => BankConnectionStatus.syncError,
    'expired' => BankConnectionStatus.expired,
    'disconnected' => BankConnectionStatus.disconnected,
    'not_connected' => BankConnectionStatus.notConnected,
    _ => null,
  };

  /// Los pagos de ese local no se están verificando.
  bool get isDown => this != BankConnectionStatus.connected;

  /// Un error de sincronización puede resolverse solo; lo demás requiere acción.
  bool get isCritical => isDown && this != BankConnectionStatus.syncError;
}
