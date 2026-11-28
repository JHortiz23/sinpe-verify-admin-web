// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Sinpe Verify Admin';

  @override
  String get loginHeadline =>
      'Verificación de pagos y gestión inteligente de clientes.';

  @override
  String get loginDescription =>
      'Automatizá la verificación de tus SINPES, evitá comprobantes falsos y conocé mejor a tus clientes.';

  @override
  String get loginFeatureBankNotification =>
      'Cada pago se confirma con la notificación del banco';

  @override
  String get loginFeatureAutoCustomers =>
      'Tus clientes se registran solos con su primer SINPE';

  @override
  String get loginFeatureAlerts => 'Alertas de duplicados y montos inusuales';

  @override
  String get loginTitle => 'Iniciá sesión';

  @override
  String get loginSubtitle => 'Usá el usuario que te entregó tu administrador.';

  @override
  String get loginUsernameLabel => 'Usuario';

  @override
  String get loginUsernameHint => 'Ej. ana';

  @override
  String get loginUsernameRequired => 'Ingresá tu usuario';

  @override
  String get loginUsernameInvalid =>
      'El usuario solo puede tener letras minúsculas, números y punto';

  @override
  String get loginPasswordLabel => 'Contraseña';

  @override
  String get loginPasswordRequired => 'Ingresá tu contraseña';

  @override
  String get commonShowPassword => 'Mostrar contraseña';

  @override
  String get commonHidePassword => 'Ocultar contraseña';

  @override
  String get loginRememberMe => 'Recordarme en este equipo';

  @override
  String get loginForgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get loginForgotPasswordMessage =>
      'Tu administrador puede restablecerla y entregarte una contraseña temporal. Tendrás que cambiarla al ingresar.';

  @override
  String get loginForgotPasswordClose => 'Entendido';

  @override
  String get loginSubmit => 'Ingresar';
}
