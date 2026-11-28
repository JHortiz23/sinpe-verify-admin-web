import 'package:flutter/foundation.dart';
import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';

/// Sesión actual de la app.
///
/// Implementación temporal con [ChangeNotifier] (sin librería de estado)
/// mientras se decide entre Bloc y Riverpod. El router la escucha para
/// redirigir al iniciar o cerrar sesión.
class AppSession extends ChangeNotifier {
  AppSession._();

  static final AppSession instance = AppSession._();

  AppUser? _user;

  AppUser? get user => _user;
  bool get isAuthenticated => _user != null;

  void signIn(AppUser user) {
    _user = user;
    notifyListeners();
  }

  void signOut() {
    _user = null;
    notifyListeners();
  }
}
