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
  String get adminDashboardActivityTitle => 'Actividad reciente';

  @override
  String get adminDashboardActivityViewAudit => 'Ver auditoría';

  @override
  String get adminDashboardActivityEmpty =>
      'Todavía no hay actividad registrada.';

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

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonLicenseStatusActive => 'Activa';

  @override
  String get commonLicenseStatusSuspended => 'Suspendida';

  @override
  String get commonLicenseStatusExpired => 'Vencida';

  @override
  String get commonLicenseStatusCancelled => 'Cancelada';

  @override
  String get commonBankConnected => 'Conectada';

  @override
  String get commonBankSyncError => 'Error de sincronización';

  @override
  String get commonBankExpired => 'Autorización vencida';

  @override
  String get commonBankDisconnected => 'Desconectada';

  @override
  String get commonBankNotConnected => 'Sin conectar';

  @override
  String get commonRelativeNow => 'Ahora';

  @override
  String commonRelativeMinutes(int minutes) {
    return 'Hace $minutes min';
  }

  @override
  String commonRelativeToday(String time) {
    return 'Hoy $time';
  }

  @override
  String commonRelativeYesterday(String time) {
    return 'Ayer $time';
  }

  @override
  String get companiesTitle => 'Compañías';

  @override
  String companiesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count compañías',
      one: '1 compañía',
    );
    return '$_temp0';
  }

  @override
  String companiesActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count activas',
      one: '1 activa',
    );
    return '$_temp0';
  }

  @override
  String get companiesCreate => 'Crear compañía';

  @override
  String get companiesFilterLabel => 'Filtrar por estado';

  @override
  String get companiesFilterAll => 'Todas';

  @override
  String get companiesFilterActive => 'Activas';

  @override
  String get companiesFilterSuspended => 'Suspendidas';

  @override
  String companiesSearchChip(String query) {
    return 'Búsqueda: $query';
  }

  @override
  String get companiesColumnCompany => 'Compañía';

  @override
  String get companiesColumnId => 'ID';

  @override
  String get companiesColumnStatus => 'Estado';

  @override
  String get companiesColumnLicense => 'Licencia';

  @override
  String get companiesColumnExpires => 'Vence';

  @override
  String get companiesColumnUsers => 'Usuarios';

  @override
  String get companiesColumnBank => 'Conexión bancaria';

  @override
  String get companiesColumnActivity => 'Actividad';

  @override
  String get companiesColumnActions => 'Acciones';

  @override
  String get companiesStatusActive => 'Activa';

  @override
  String get companiesStatusSuspended => 'Suspendida';

  @override
  String companiesBankLocations(int count) {
    return '$count locales';
  }

  @override
  String companiesUsersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count usuarios',
      one: '1 usuario',
    );
    return '$_temp0';
  }

  @override
  String get companiesNoActivity => 'Sin actividad';

  @override
  String get companiesActionView => 'Ver';

  @override
  String get companiesActionSuspend => 'Suspender';

  @override
  String get companiesActionReactivate => 'Reactivar';

  @override
  String get companiesActionRevoke => 'Revocar accesos';

  @override
  String get companiesMoreActions => 'Más acciones';

  @override
  String companiesSuspendTitle(String name) {
    return '¿Suspender $name?';
  }

  @override
  String companiesSuspendBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Los $count usuarios de $name perderán acceso de inmediato. La verificación de SINPES se detiene hasta que la reactivés. Los datos se conservan.',
      one:
          'El usuario de $name perderá acceso de inmediato. La verificación de SINPES se detiene hasta que la reactivés. Los datos se conservan.',
      zero:
          'Nadie de $name podrá ingresar. La verificación de SINPES se detiene hasta que la reactivés. Los datos se conservan.',
    );
    return '$_temp0';
  }

  @override
  String get companiesSuspendConfirm => 'Suspender compañía';

  @override
  String companiesReactivateTitle(String name) {
    return '¿Reactivar $name?';
  }

  @override
  String companiesReactivateBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Sus $count usuarios podrán volver a ingresar y se reanuda el monitoreo de SINPES.',
      one: 'Su usuario podrá volver a ingresar y se reanuda el monitoreo de SINPES.',
      zero: 'La compañía podrá volver a operar y se reanuda el monitoreo de SINPES.',
    );
    return '$_temp0';
  }

  @override
  String get companiesReactivateConfirm => 'Reactivar compañía';

  @override
  String companiesRevokeTitle(String name) {
    return '¿Revocar los accesos de $name?';
  }

  @override
  String companiesRevokeBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Los $count usuarios de $name cerrarán sesión de inmediato en todos sus dispositivos y deberán volver a ingresar.',
      one:
          'El usuario de $name cerrará sesión de inmediato en todos sus dispositivos y deberá volver a ingresar.',
    );
    return '$_temp0';
  }

  @override
  String get companiesRevokeConfirm => 'Revocar accesos';

  @override
  String companiesSuspended(String name) {
    return '$name fue suspendida.';
  }

  @override
  String companiesReactivated(String name) {
    return '$name fue reactivada.';
  }

  @override
  String companiesRevoked(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se cerraron las sesiones de $count usuarios de $name.',
      one: 'Se cerró la sesión de 1 usuario de $name.',
      zero: '$name no tenía sesiones abiertas.',
    );
    return '$_temp0';
  }

  @override
  String get companiesActionError =>
      'No pudimos completar la acción. Intentá de nuevo.';

  @override
  String get companiesEmpty => 'No hay compañías con estos filtros.';

  @override
  String get companiesLoadError =>
      'No pudimos cargar las compañías. Revisá tu conexión e intentá de nuevo.';

  @override
  String get commonBack => 'Atrás';

  @override
  String get commonNext => 'Siguiente';

  @override
  String get companyCreateTitle => 'Crear compañía';

  @override
  String get companyCreateSubtitle =>
      'Alta de un comercio nuevo con su licencia y su administrador inicial.';

  @override
  String get companyCreateStepBusiness => 'Datos del negocio';

  @override
  String get companyCreateStepLicense => 'Licencia';

  @override
  String get companyCreateStepAdmin => 'Administrador inicial';

  @override
  String companyCreateStepProgress(int current, int total) {
    return 'Paso $current de $total';
  }

  @override
  String get companyCreateTradeName => 'Nombre comercial';

  @override
  String get companyCreateTradeNameHint => 'Ej. Pulpería Doña Rosa';

  @override
  String get companyCreateLegalName => 'Razón social';

  @override
  String get companyCreateLegalNameHint => 'Ej. Comercial Rosa S.A.';

  @override
  String get companyCreateLegalId => 'Cédula jurídica';

  @override
  String get companyCreateLegalIdHint => '3-101-123456';

  @override
  String get companyCreatePhone => 'Teléfono';

  @override
  String get companyCreatePhoneHint => '2222-0000';

  @override
  String get companyCreateEmail => 'Correo';

  @override
  String get companyCreateEmailHint => 'hola@comercio.cr';

  @override
  String get companyCreateAddress => 'Dirección';

  @override
  String companyCreatePlanLimits(int users, int locations) {
    String _temp0 = intl.Intl.pluralLogic(
      users,
      locale: localeName,
      other: 'Hasta $users usuarios',
      one: 'Hasta 1 usuario',
    );
    String _temp1 = intl.Intl.pluralLogic(
      locations,
      locale: localeName,
      other: '$locations locales',
      one: '1 local',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get companyCreatePlanLabel => 'Tipo de licencia';

  @override
  String get companyCreateStart => 'Inicio';

  @override
  String get companyCreateEnd => 'Vencimiento';

  @override
  String get companyCreateMaxUsers => 'Usuarios permitidos';

  @override
  String get companyCreateMaxLocations => 'Locales permitidos';

  @override
  String get companyCreateAdminName => 'Nombre del administrador';

  @override
  String get companyCreateAdminNameHint => 'Ej. Rosa Quirós';

  @override
  String get companyCreateAdminEmail => 'Correo';

  @override
  String get companyCreateAdminEmailHint => 'rosa@comercio.cr';

  @override
  String get companyCreateAdminUsername => 'Usuario';

  @override
  String get companyCreateAdminUsernameHint => 'rosa';

  @override
  String get companyCreateAdminNote =>
      'Generamos una contraseña temporal para entregar manualmente. Se le pedirá cambiarla en el primer ingreso.';

  @override
  String get companyCreateSubmit => 'Crear compañía';

  @override
  String get companyCreateErrorRequired => 'Este dato es obligatorio.';

  @override
  String get companyCreateErrorLegalId => 'Usá el formato 3-101-123456.';

  @override
  String get companyCreateErrorPhone => 'El teléfono debe tener 8 dígitos.';

  @override
  String get companyCreateErrorEmail => 'El correo no parece válido.';

  @override
  String get companyCreateErrorUsername =>
      'Usá solo minúsculas, números y punto.';

  @override
  String get companyCreateErrorEndBeforeStart =>
      'El vencimiento debe ser posterior al inicio.';

  @override
  String get companyCreateErrorEndInPast =>
      'El vencimiento debe ser una fecha futura.';

  @override
  String get companyCreateErrorLimit => 'Indicá un número mayor que 0.';

  @override
  String get companyCreateErrorNameTaken =>
      'Ya existe una compañía con ese nombre.';

  @override
  String get companyCreateErrorLegalIdTaken =>
      'Ya existe una compañía con esa cédula jurídica.';

  @override
  String get companyCreateErrorUsernameTaken =>
      'Ese usuario ya existe. Probá con otro.';

  @override
  String get companyCreateErrorGeneric =>
      'No pudimos crear la compañía. Revisá tu conexión e intentá de nuevo.';

  @override
  String companyCreateDoneTitle(String name) {
    return '$name quedó creada';
  }

  @override
  String get companyCreateDoneSubtitle =>
      'Entregá estas credenciales al administrador del comercio.';

  @override
  String get companyCreateDoneAdmin => 'Administrador';

  @override
  String get companyCreateDoneUsername => 'Usuario';

  @override
  String get companyCreateDonePassword => 'Contraseña temporal';

  @override
  String get companyCreateDoneNote =>
      'En el primer ingreso se le pedirá cambiar la contraseña. Entregala por un medio seguro: no se vuelve a mostrar.';

  @override
  String get companyCreateDoneCopy => 'Copiar credenciales';

  @override
  String get companyCreateDoneCopied => 'Credenciales copiadas';

  @override
  String get companyCreateDoneAnother => 'Crear otra';

  @override
  String get companyCreateDoneViewCompany => 'Ver compañía';

  @override
  String companyCreateCredentialsText(String username, String password) {
    return 'Usuario: $username · Contraseña temporal: $password';
  }

  @override
  String get auditActionUserActivated => 'Usuario activado';

  @override
  String get auditActionUserDeactivated => 'Usuario desactivado';

  @override
  String get auditActionLicenseRenewed => 'Licencia renovada';

  @override
  String get auditActionLicenseCancelled => 'Licencia cancelada';

  @override
  String get auditActionBankReconnectRequested => 'Aviso de reconexión enviado';

  @override
  String get commonSaveChanges => 'Guardar cambios';

  @override
  String get commonRoleAdmin => 'Administrador';

  @override
  String get commonRoleEmployee => 'Empleado';

  @override
  String get commonUserActive => 'Activo';

  @override
  String get commonUserInactive => 'Inactivo';

  @override
  String get companyDetailBack => 'Compañías';

  @override
  String companyDetailCreatedOn(String code, String date) {
    return '$code · creada el $date';
  }

  @override
  String get companyDetailNotFound =>
      'No encontramos esta compañía. Puede que el enlace esté mal escrito.';

  @override
  String get companyDetailLoadError =>
      'No pudimos cargar la compañía. Revisá tu conexión e intentá de nuevo.';

  @override
  String get companyDetailTabSummary => 'Resumen';

  @override
  String get companyDetailTabUsers => 'Usuarios';

  @override
  String get companyDetailTabBank => 'Conexiones bancarias';

  @override
  String get companyDetailTabLicense => 'Licencia';

  @override
  String get companyDetailTabActivity => 'Actividad';

  @override
  String get companyDetailStatTransactions => 'Transacciones procesadas';

  @override
  String get companyDetailStatCustomers => 'Clientes registrados';

  @override
  String get companyDetailStatActiveUsers => 'Usuarios activos';

  @override
  String get companyDetailStatLocations => 'Locales';

  @override
  String get companyDetailStatLastActivity => 'Última actividad';

  @override
  String companyDetailOfLimit(int used, int limit) {
    return '$used de $limit';
  }

  @override
  String get companyDetailPrivacyNote =>
      'Por privacidad, este panel muestra solo métricas agregadas. Los datos personales de los clientes del comercio no son visibles para SINPE VERIFY.';

  @override
  String get companyDetailUsersEmpty => 'Sin usuarios.';

  @override
  String get companyDetailUserPending => 'Pendiente de primer ingreso';

  @override
  String companyDetailUserLastAccess(String when) {
    return 'Último acceso $when';
  }

  @override
  String get companyDetailUserNeverAccessed => 'Sin accesos';

  @override
  String get companyDetailResetPassword => 'Restablecer clave';

  @override
  String get companyDetailDeactivate => 'Desactivar';

  @override
  String get companyDetailActivate => 'Activar';

  @override
  String companyDetailResetTitle(String name) {
    return '¿Restablecer la contraseña de $name?';
  }

  @override
  String companyDetailResetBody(String firstName) {
    return 'Se generará una contraseña temporal para entregar manualmente. $firstName deberá cambiarla al ingresar.';
  }

  @override
  String get companyDetailResetConfirm => 'Restablecer';

  @override
  String get companyDetailResetDoneTitle => 'Contraseña restablecida';

  @override
  String companyDetailResetDoneBody(String name) {
    return 'Entregá estas credenciales a $name.';
  }

  @override
  String companyDetailDeactivateTitle(String name) {
    return '¿Desactivar a $name?';
  }

  @override
  String companyDetailDeactivateBody(String name, String company) {
    return '$name ($company) no podrá ingresar desde ahora. Su historial se conserva.';
  }

  @override
  String companyDetailActivateTitle(String name) {
    return '¿Activar a $name?';
  }

  @override
  String companyDetailActivateBody(String name) {
    return '$name podrá volver a ingresar.';
  }

  @override
  String companyDetailUserDeactivated(String name) {
    return '$name fue desactivado.';
  }

  @override
  String companyDetailUserActivated(String name) {
    return '$name fue activado.';
  }

  @override
  String get companyDetailBankTitle => 'Locales y correos bancarios';

  @override
  String companyDetailBankLimit(int used, int limit, String plan) {
    return '$used de $limit locales permitidos · licencia $plan';
  }

  @override
  String get companyDetailBankNoEmail => 'sin correo';

  @override
  String companyDetailBankSynced(String status, String when) {
    return '$status · $when';
  }

  @override
  String get companyDetailBankHint =>
      'El cambio de correo lo hace el Administrador del comercio desde su Configuración.';

  @override
  String get companyDetailBankAskReconnect =>
      'Avisar al comercio que reconecte';

  @override
  String companyDetailBankAskSent(String name) {
    return 'Aviso enviado a los administradores de $name.';
  }

  @override
  String get companyDetailBankNoLocations =>
      'Esta compañía todavía no tiene locales.';

  @override
  String get companyDetailLicenseTitle => 'Licencia';

  @override
  String companyDetailLicensePeriod(String start, String end) {
    return 'Desde $start · vence $end';
  }

  @override
  String get companyDetailLicenseCancel => 'Cancelar licencia';

  @override
  String get companyDetailLicenseRenew => 'Renovar 12 meses';

  @override
  String get companyDetailLicenseSaved => 'Licencia actualizada.';

  @override
  String companyDetailLicenseRenewed(String name, String date) {
    return 'Licencia de $name renovada hasta el $date.';
  }

  @override
  String companyDetailLicenseCancelled(String name) {
    return 'Licencia de $name cancelada.';
  }

  @override
  String companyDetailLicenseCancelTitle(String name) {
    return '¿Cancelar la licencia de $name?';
  }

  @override
  String companyDetailLicenseCancelBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Los $count usuarios activos de $name perderán acceso de inmediato y no podrán ingresar hasta que se emita una licencia nueva.',
      one:
          'El usuario activo de $name perderá acceso de inmediato y no podrá ingresar hasta que se emita una licencia nueva.',
      zero:
          'Nadie de $name podrá ingresar hasta que se emita una licencia nueva.',
    );
    return '$_temp0';
  }

  @override
  String companyDetailLicenseErrorUsersBelow(int count) {
    return 'No puede ser menor que los usuarios activos ($count).';
  }

  @override
  String companyDetailLicenseErrorLocationsBelow(int count) {
    return 'No puede ser menor que los locales actuales ($count).';
  }

  @override
  String get companyDetailLicenseErrorEnd =>
      'El vencimiento debe ser posterior al inicio.';

  @override
  String get companyDetailActivityEmpty =>
      'Sin actividad registrada para esta compañía.';

  @override
  String get commonClose => 'Cerrar';

  @override
  String get auditActionUserUpdated => 'Usuario actualizado';

  @override
  String get auditActionSessionsRevoked => 'Sesiones revocadas';

  @override
  String get commonCredentialsUsername => 'Usuario';

  @override
  String get commonCredentialsPassword => 'Contraseña temporal';

  @override
  String commonCredentialsDeliverTo(String name) {
    return 'Entregá estas credenciales a $name.';
  }

  @override
  String get commonCredentialsNote =>
      'En el primer ingreso se le pedirá cambiar la contraseña. Entregala por un medio seguro: no se vuelve a mostrar.';

  @override
  String get commonCredentialsCopy => 'Copiar credenciales';

  @override
  String get commonCredentialsCopied => 'Credenciales copiadas';

  @override
  String commonCredentialsText(String username, String password) {
    return 'Usuario: $username · Contraseña temporal: $password';
  }

  @override
  String get platformUsersTitle => 'Usuarios';

  @override
  String get platformUsersSubtitle =>
      'Administradores y empleados de todas las compañías.';

  @override
  String get platformUsersCreate => 'Crear usuario';

  @override
  String get platformUsersSearchHint =>
      'Buscar por nombre, usuario, correo o compañía';

  @override
  String get platformUsersSearchLabel => 'Buscar usuarios';

  @override
  String get platformUsersTabAdmins => 'Administradores';

  @override
  String get platformUsersTabEmployees => 'Empleados';

  @override
  String get platformUsersColumnName => 'Nombre';

  @override
  String get platformUsersColumnUsername => 'Usuario';

  @override
  String get platformUsersColumnCompany => 'Compañía';

  @override
  String get platformUsersColumnStatus => 'Estado';

  @override
  String get platformUsersColumnLastAccess => 'Último acceso';

  @override
  String get platformUsersColumnActions => 'Acciones';

  @override
  String get platformUsersLastAccessPending => 'Primer ingreso pendiente';

  @override
  String get platformUsersLastAccessNever => 'Sin accesos';

  @override
  String get platformUsersActionEdit => 'Editar';

  @override
  String get platformUsersActionReset => 'Restablecer clave';

  @override
  String get platformUsersActionRevoke => 'Revocar sesiones';

  @override
  String get platformUsersActionDeactivate => 'Desactivar';

  @override
  String get platformUsersActionActivate => 'Activar';

  @override
  String get platformUsersMoreActions => 'Más acciones';

  @override
  String get platformUsersEmpty => 'No hay usuarios con estos filtros.';

  @override
  String get platformUsersLoadError =>
      'No pudimos cargar los usuarios. Revisá tu conexión e intentá de nuevo.';

  @override
  String get platformUsersSheetCreateTitle => 'Crear usuario';

  @override
  String get platformUsersSheetEditTitle => 'Editar usuario';

  @override
  String get platformUsersFieldName => 'Nombre completo';

  @override
  String get platformUsersFieldNameHint => 'Ej. Rosa Quirós';

  @override
  String get platformUsersFieldEmail => 'Correo';

  @override
  String get platformUsersFieldEmailHint => 'rosa@comercio.cr';

  @override
  String get platformUsersFieldUsername => 'Usuario';

  @override
  String get platformUsersFieldUsernameHint => 'rosa';

  @override
  String get platformUsersFieldCompany => 'Compañía asignada';

  @override
  String get platformUsersFieldCompanyHint => 'Elegí una compañía';

  @override
  String get platformUsersFieldRole => 'Rol';

  @override
  String get platformUsersRoleAdminDesc =>
      'Gestiona empleados, configuración y categorías de su compañía.';

  @override
  String get platformUsersRoleEmployeeDesc =>
      'Verifica pagos y consulta clientes.';

  @override
  String get platformUsersEmployeeNote =>
      'El empleado queda asignado a todos los locales de la compañía. Su Administrador puede ajustarlos después.';

  @override
  String get platformUsersErrorRequired => 'Este dato es obligatorio.';

  @override
  String get platformUsersErrorEmail => 'El correo no parece válido.';

  @override
  String get platformUsersErrorUsername =>
      'Usá solo minúsculas, números y punto.';

  @override
  String get platformUsersErrorUsernameTaken =>
      'Ese usuario ya existe. Probá con otro.';

  @override
  String platformUsersErrorUserLimit(int max) {
    return 'La licencia de esta compañía permite $max usuarios activos.';
  }

  @override
  String get platformUsersErrorGeneric =>
      'No pudimos guardar el usuario. Intentá de nuevo.';

  @override
  String get platformUsersSaved => 'Cambios guardados.';

  @override
  String get platformUsersCreatedTitle => 'Usuario creado';

  @override
  String platformUsersResetTitle(String name) {
    return '¿Restablecer la contraseña de $name?';
  }

  @override
  String platformUsersResetBody(String firstName) {
    return 'Se generará una contraseña temporal para entregar manualmente. $firstName deberá cambiarla al ingresar.';
  }

  @override
  String get platformUsersResetConfirm => 'Restablecer';

  @override
  String get platformUsersResetDoneTitle => 'Contraseña restablecida';

  @override
  String platformUsersDeactivateTitle(String name) {
    return '¿Desactivar a $name?';
  }

  @override
  String platformUsersDeactivateBody(String name, String company) {
    return '$name ($company) no podrá ingresar desde ahora. Su historial se conserva.';
  }

  @override
  String platformUsersActivateTitle(String name) {
    return '¿Activar a $name?';
  }

  @override
  String platformUsersActivateBody(String name) {
    return '$name podrá volver a ingresar.';
  }

  @override
  String platformUsersDeactivated(String name) {
    return '$name fue desactivado.';
  }

  @override
  String platformUsersActivated(String name) {
    return '$name fue activado.';
  }

  @override
  String platformUsersRevokeTitle(String name) {
    return '¿Cerrar las sesiones de $name?';
  }

  @override
  String platformUsersRevokeBody(String name) {
    return '$name cerrará sesión de inmediato en todos sus dispositivos y deberá volver a ingresar.';
  }

  @override
  String get platformUsersRevokeConfirm => 'Revocar sesiones';

  @override
  String platformUsersRevoked(String name) {
    return 'Se cerraron las sesiones de $name.';
  }

  @override
  String get platformUsersActionError =>
      'No pudimos completar la acción. Intentá de nuevo.';

  @override
  String get sideMenuShortUsers => 'Usuarios';

  @override
  String commonLicenseExpiresIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Vence en $days días',
      one: 'Vence en 1 día',
      zero: 'Vence hoy',
    );
    return '$_temp0';
  }

  @override
  String commonLicensePillLabeled(String status) {
    return 'Licencia $status';
  }

  @override
  String get licensesTitle => 'Licencias';

  @override
  String get licensesSubtitle =>
      'Ordenadas por vencimiento. Las que vencen en 30 días o menos aparecen resaltadas.';

  @override
  String get licensesColumnCompany => 'Compañía';

  @override
  String get licensesColumnPlan => 'Tipo';

  @override
  String get licensesColumnStatus => 'Estado';

  @override
  String get licensesColumnStart => 'Inicio';

  @override
  String get licensesColumnEnd => 'Vence';

  @override
  String get licensesColumnRemaining => 'Restante';

  @override
  String get licensesColumnUsers => 'Usuarios';

  @override
  String get licensesColumnLocations => 'Locales';

  @override
  String get licensesColumnActions => 'Acciones';

  @override
  String licensesDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '1 día',
      zero: 'Vence hoy',
    );
    return '$_temp0';
  }

  @override
  String licensesExpiredAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Venció hace $days días',
      one: 'Venció hace 1 día',
    );
    return '$_temp0';
  }

  @override
  String get licensesNoRemaining => '—';

  @override
  String licensesLimits(int users, int locations) {
    String _temp0 = intl.Intl.pluralLogic(
      users,
      locale: localeName,
      other: '$users usuarios',
      one: '1 usuario',
    );
    String _temp1 = intl.Intl.pluralLogic(
      locations,
      locale: localeName,
      other: '$locations locales',
      one: '1 local',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String licensesPeriod(String start, String end) {
    return '$start – $end';
  }

  @override
  String get licensesActionRenew => 'Renovar';

  @override
  String get licensesActionEdit => 'Editar';

  @override
  String licensesRenewTitle(String name) {
    return '¿Renovar la licencia de $name?';
  }

  @override
  String licensesRenewBody(String plan, String date) {
    return 'Se suma un año: la licencia $plan quedará activa hasta el $date.';
  }

  @override
  String get licensesRenewConfirm => 'Renovar 12 meses';

  @override
  String licensesRenewed(String name, String date) {
    return 'Licencia de $name renovada hasta el $date.';
  }

  @override
  String get licensesActionError =>
      'No pudimos renovar la licencia. Intentá de nuevo.';

  @override
  String get licensesEmpty => 'Todavía no hay licencias.';

  @override
  String get licensesLoadError =>
      'No pudimos cargar las licencias. Revisá tu conexión e intentá de nuevo.';

  @override
  String get licensesCardPeriod => 'Vigencia';

  @override
  String get licensesCardLimits => 'Límites';

  @override
  String get platformActivityTitle => 'Actividad';

  @override
  String get platformActivitySubtitle =>
      'Registro de auditoría del panel administrativo.';

  @override
  String get platformActivityFilterLabel => 'Filtrar por acción';

  @override
  String get platformActivityFilterAll => 'Todas las acciones';

  @override
  String get platformActivityColumnAction => 'Acción';

  @override
  String get platformActivityColumnDetail => 'Detalle';

  @override
  String get platformActivityColumnActor => 'Actor';

  @override
  String get platformActivityColumnDate => 'Fecha y hora';

  @override
  String get platformActivityEmpty => 'Sin registros.';

  @override
  String get platformActivityLoadMore => 'Cargar más';

  @override
  String platformActivityShowing(int shown, int total) {
    return 'Mostrando $shown de $total';
  }

  @override
  String get platformActivityLoadError =>
      'No pudimos cargar la actividad. Revisá tu conexión e intentá de nuevo.';

  @override
  String get auditActionSettingsUpdated => 'Configuración actualizada';

  @override
  String get commonDiscard => 'Descartar';

  @override
  String get commonSave => 'Guardar';

  @override
  String get platformSettingsTitle => 'Configuración de la plataforma';

  @override
  String get platformSettingsSubtitle => 'Aplica a todas las compañías.';

  @override
  String get platformSettingsSupportSection => 'Soporte';

  @override
  String get platformSettingsSupportHint =>
      'Aparecen en los mensajes de bloqueo del ingreso (licencia vencida, compañía suspendida, usuario desactivado).';

  @override
  String get platformSettingsSupportEmail => 'Correo de soporte';

  @override
  String get platformSettingsSupportEmailHint => 'soporte@sinpeverify.cr';

  @override
  String get platformSettingsSupportPhone => 'Teléfono de soporte';

  @override
  String get platformSettingsSupportPhoneHint => '4000-1234';

  @override
  String get platformSettingsLicensesSection => 'Licencias';

  @override
  String get platformSettingsWarningDays => 'Avisar vencimientos con (días)';

  @override
  String get platformSettingsAutoBlock =>
      'Bloquear el acceso al vencer la licencia';

  @override
  String get platformSettingsAutoBlockDesc =>
      'Los usuarios ven el aviso de licencia vencida al ingresar.';

  @override
  String get platformSettingsNotifyAdmins =>
      'Avisar a los administradores de comercio antes del vencimiento';

  @override
  String get platformSettingsNotifyAdminsDesc =>
      'Se envía según los días configurados.';

  @override
  String get platformSettingsSecuritySection => 'Seguridad';

  @override
  String get platformSettingsTwoFactor =>
      'Exigir verificación en dos pasos al Super Admin';

  @override
  String get platformSettingsTwoFactorDesc =>
      'Recomendado para cuentas del equipo SINPE VERIFY.';

  @override
  String platformSettingsLastUpdate(String who, String when) {
    return 'Última actualización: $who · $when';
  }

  @override
  String get platformSettingsErrorRequired => 'Este dato es obligatorio.';

  @override
  String get platformSettingsErrorEmail => 'El correo no parece válido.';

  @override
  String get platformSettingsErrorPhone => 'El teléfono debe tener 8 dígitos.';

  @override
  String get platformSettingsErrorDays => 'Indicá un número entre 1 y 90.';

  @override
  String get platformSettingsSaved => 'Configuración guardada.';

  @override
  String get platformSettingsSaveError =>
      'No pudimos guardar la configuración. Intentá de nuevo.';

  @override
  String get platformSettingsLoadError =>
      'No pudimos cargar la configuración. Revisá tu conexión e intentá de nuevo.';

  @override
  String get platformSettingsTwoFactorOffTitle =>
      '¿Quitar la verificación en dos pasos?';

  @override
  String get platformSettingsTwoFactorOffBody =>
      'Las cuentas del equipo SINPE VERIFY podrán ingresar solo con su contraseña. Si una se filtra, quien la tenga entra al panel de todas las compañías.';

  @override
  String get platformSettingsAutoBlockOffTitle =>
      '¿Dejar de bloquear al vencer la licencia?';

  @override
  String get platformSettingsAutoBlockOffBody =>
      'Las compañías con la licencia vencida van a seguir entrando y usando la plataforma hasta que las suspendás a mano.';

  @override
  String get platformSettingsConfirmSave => 'Guardar de todas formas';
}
