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

  @override
  String get loginErrorInvalidCredentials =>
      'Usuario o contraseña incorrectos.';

  @override
  String get roleSuperAdmin => 'Super Admin';

  @override
  String get roleAdmin => 'Administrador';

  @override
  String get roleEmployee => 'Empleado';

  @override
  String get sideMenuNavigationLabel => 'Menú principal';

  @override
  String get sideMenuAdminBadge => 'ADMIN';

  @override
  String get sideMenuAdminEnvironmentTitle => 'Entorno de administración';

  @override
  String get sideMenuAdminEnvironmentBody =>
      'No muestra datos personales de los clientes de los comercios.';

  @override
  String get sideMenuMore => 'Más';

  @override
  String get sideMenuMoreTitle => 'Más opciones';

  @override
  String get sideMenuLogout => 'Cerrar sesión';

  @override
  String get sideMenuLoadError => 'No pudimos cargar el menú.';

  @override
  String get sideMenuRetry => 'Reintentar';

  @override
  String get sideMenuModuleNotAvailable =>
      'Este módulo todavía no está disponible.';

  @override
  String get sideMenuSectionOperations => 'Operaciones';

  @override
  String get sideMenuSectionCustomers => 'Clientes';

  @override
  String get sideMenuSectionMarketing => 'Marketing';

  @override
  String get sideMenuSectionManagement => 'Gestión';

  @override
  String get sideMenuSectionCompanies => 'Compañías';

  @override
  String get sideMenuSectionUsers => 'Usuarios';

  @override
  String get sideMenuSectionPlatform => 'Plataforma';

  @override
  String get sideMenuItemDashboard => 'Dashboard';

  @override
  String get sideMenuItemSinpeVerification => 'Verificación SINPE';

  @override
  String get sideMenuItemHistory => 'Historial';

  @override
  String get sideMenuItemCustomerDirectory => 'Directorio';

  @override
  String get sideMenuItemCampaigns => 'Campañas';

  @override
  String get sideMenuItemEmployees => 'Empleados';

  @override
  String get sideMenuItemReports => 'Reportes';

  @override
  String get sideMenuItemSettings => 'Configuración';

  @override
  String get sideMenuItemCompanyList => 'Listado';

  @override
  String get sideMenuItemCompanyCreate => 'Crear compañía';

  @override
  String get sideMenuItemPlatformUsers => 'Administradores y empleados';

  @override
  String get sideMenuItemLicenses => 'Licencias';

  @override
  String get sideMenuItemPlatformActivity => 'Actividad';

  @override
  String get sideMenuShortHome => 'Inicio';

  @override
  String get sideMenuShortVerify => 'Verificar';

  @override
  String get sideMenuShortCustomers => 'Clientes';

  @override
  String get sideMenuShortCompanies => 'Compañías';

  @override
  String get sideMenuTagPhase2 => 'Fase 2';

  @override
  String get commonClearSearch => 'Limpiar búsqueda';

  @override
  String get sideMenuSearchCompaniesHint => 'Buscar compañías por nombre o ID';

  @override
  String get sideMenuSearchCompaniesLabel => 'Buscar compañías';

  @override
  String get sideMenuProfileMenu => 'Menú de perfil';
}
