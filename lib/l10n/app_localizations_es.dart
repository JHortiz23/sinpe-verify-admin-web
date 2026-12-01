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

  @override
  String get commonRetry => 'Reintentar';

  @override
  String get commonSystem => 'Sistema';

  @override
  String get commonLicensePlanBasic => 'Básica';

  @override
  String get commonLicensePlanPro => 'Pro';

  @override
  String get commonLicensePlanEnterprise => 'Empresa';

  @override
  String get adminDashboardTitle => 'Panel administrativo';

  @override
  String adminDashboardSubtitle(String date) {
    return 'Estado de la plataforma · $date';
  }

  @override
  String get adminDashboardDatePattern => 'EEEE d \'de\' MMMM';

  @override
  String get adminDashboardLoadError =>
      'No pudimos cargar el panel. Revisá tu conexión e intentá de nuevo.';

  @override
  String get adminDashboardStatCompanies => 'Compañías registradas';

  @override
  String adminDashboardStatCompaniesDetail(String active, String suspended) {
    return '$active activas · $suspended suspendidas';
  }

  @override
  String get adminDashboardStatUsers => 'Usuarios activos';

  @override
  String get adminDashboardStatUsersDetail => 'En todas las compañías';

  @override
  String get adminDashboardStatTransactions => 'Transacciones procesadas';

  @override
  String get adminDashboardStatTransactionsDetail =>
      'Acumulado de la plataforma';

  @override
  String get adminDashboardStatNewCompanies => 'Compañías nuevas';

  @override
  String get adminDashboardStatNewCompaniesDetail => 'Este mes';

  @override
  String get adminDashboardStatExpiringLicenses =>
      'Licencias por vencer (30 días)';

  @override
  String get adminDashboardStatExpiringLicensesAction => 'Ver licencias';

  @override
  String get adminDashboardStatBankDown => 'Conexión bancaria caída';

  @override
  String get adminDashboardStatBankDownDetail =>
      'Compañías activas sin monitoreo';

  @override
  String get adminDashboardFollowUpsTitle => 'Requieren seguimiento';

  @override
  String get adminDashboardFollowUpsEmpty => 'Todo en orden.';

  @override
  String get adminDashboardFollowUpViewCompany => 'Ver compañía';

  @override
  String adminDashboardFollowUpLicenseExpiring(
    int days,
    String plan,
    String date,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Licencia $plan vence en $days días · $date',
      one: 'Licencia $plan vence en 1 día · $date',
      zero: 'Licencia $plan vence hoy · $date',
    );
    return '$_temp0';
  }

  @override
  String get adminDashboardFollowUpLicenseExpired =>
      'Licencia vencida: sus usuarios no pueden ingresar';

  @override
  String get adminDashboardFollowUpLicenseCancelled =>
      'Licencia cancelada: sus usuarios no pueden ingresar';

  @override
  String adminDashboardFollowUpBank(String status) {
    return 'Conexión bancaria: $status';
  }

  @override
  String get adminDashboardBankExpired => 'autorización vencida';

  @override
  String get adminDashboardBankDisconnected => 'desconectada';

  @override
  String get adminDashboardBankSyncError => 'error de sincronización';

  @override
  String get adminDashboardBankNotConnected => 'sin conectar';

  @override
  String get adminDashboardActivityTitle => 'Actividad reciente';

  @override
  String get adminDashboardActivityViewAudit => 'Ver auditoría';

  @override
  String get adminDashboardActivityEmpty =>
      'Todavía no hay actividad registrada.';

  @override
  String adminDashboardActivityToday(String time) {
    return 'Hoy $time';
  }

  @override
  String get auditActionLogin => 'Inició sesión';

  @override
  String get auditActionCompanyCreated => 'Compañía creada';

  @override
  String get auditActionCompanySuspended => 'Compañía suspendida';

  @override
  String get auditActionCompanyReactivated => 'Compañía reactivada';

  @override
  String get auditActionAccessRevoked => 'Acceso revocado';

  @override
  String get auditActionUserCreated => 'Usuario creado';

  @override
  String get auditActionPasswordReset => 'Contraseña restablecida';

  @override
  String get auditActionLicenseUpdated => 'Licencia modificada';

  @override
  String get auditActionLicenseExpired => 'Licencia vencida';

  @override
  String get auditActionOther => 'Acción registrada';
}
