import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// Nombre principal de la aplicación.
  ///
  /// In es, this message translates to:
  /// **'Sinpe Verify Admin'**
  String get appTitle;

  /// No description provided for @loginHeadline.
  ///
  /// In es, this message translates to:
  /// **'Verificación de pagos y gestión inteligente de clientes.'**
  String get loginHeadline;

  /// No description provided for @loginDescription.
  ///
  /// In es, this message translates to:
  /// **'Automatizá la verificación de tus SINPES, evitá comprobantes falsos y conocé mejor a tus clientes.'**
  String get loginDescription;

  /// No description provided for @loginFeatureBankNotification.
  ///
  /// In es, this message translates to:
  /// **'Cada pago se confirma con la notificación del banco'**
  String get loginFeatureBankNotification;

  /// No description provided for @loginFeatureAutoCustomers.
  ///
  /// In es, this message translates to:
  /// **'Tus clientes se registran solos con su primer SINPE'**
  String get loginFeatureAutoCustomers;

  /// No description provided for @loginFeatureAlerts.
  ///
  /// In es, this message translates to:
  /// **'Alertas de duplicados y montos inusuales'**
  String get loginFeatureAlerts;

  /// No description provided for @loginTitle.
  ///
  /// In es, this message translates to:
  /// **'Iniciá sesión'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Usá el usuario que te entregó tu administrador.'**
  String get loginSubtitle;

  /// No description provided for @loginUsernameLabel.
  ///
  /// In es, this message translates to:
  /// **'Usuario'**
  String get loginUsernameLabel;

  /// No description provided for @loginUsernameHint.
  ///
  /// In es, this message translates to:
  /// **'Ej. ana'**
  String get loginUsernameHint;

  /// No description provided for @loginUsernameRequired.
  ///
  /// In es, this message translates to:
  /// **'Ingresá tu usuario'**
  String get loginUsernameRequired;

  /// No description provided for @loginUsernameInvalid.
  ///
  /// In es, this message translates to:
  /// **'El usuario solo puede tener letras minúsculas, números y punto'**
  String get loginUsernameInvalid;

  /// No description provided for @loginPasswordLabel.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get loginPasswordLabel;

  /// No description provided for @loginPasswordRequired.
  ///
  /// In es, this message translates to:
  /// **'Ingresá tu contraseña'**
  String get loginPasswordRequired;

  /// No description provided for @commonShowPassword.
  ///
  /// In es, this message translates to:
  /// **'Mostrar contraseña'**
  String get commonShowPassword;

  /// No description provided for @commonHidePassword.
  ///
  /// In es, this message translates to:
  /// **'Ocultar contraseña'**
  String get commonHidePassword;

  /// No description provided for @loginRememberMe.
  ///
  /// In es, this message translates to:
  /// **'Recordarme en este equipo'**
  String get loginRememberMe;

  /// No description provided for @loginForgotPassword.
  ///
  /// In es, this message translates to:
  /// **'¿Olvidaste tu contraseña?'**
  String get loginForgotPassword;

  /// No description provided for @loginForgotPasswordMessage.
  ///
  /// In es, this message translates to:
  /// **'Tu administrador puede restablecerla y entregarte una contraseña temporal. Tendrás que cambiarla al ingresar.'**
  String get loginForgotPasswordMessage;

  /// No description provided for @loginForgotPasswordClose.
  ///
  /// In es, this message translates to:
  /// **'Entendido'**
  String get loginForgotPasswordClose;

  /// No description provided for @loginSubmit.
  ///
  /// In es, this message translates to:
  /// **'Ingresar'**
  String get loginSubmit;

  /// No description provided for @loginErrorInvalidCredentials.
  ///
  /// In es, this message translates to:
  /// **'Usuario o contraseña incorrectos.'**
  String get loginErrorInvalidCredentials;

  /// No description provided for @roleSuperAdmin.
  ///
  /// In es, this message translates to:
  /// **'Super Admin'**
  String get roleSuperAdmin;

  /// No description provided for @roleAdmin.
  ///
  /// In es, this message translates to:
  /// **'Administrador'**
  String get roleAdmin;

  /// No description provided for @roleEmployee.
  ///
  /// In es, this message translates to:
  /// **'Empleado'**
  String get roleEmployee;

  /// No description provided for @sideMenuNavigationLabel.
  ///
  /// In es, this message translates to:
  /// **'Menú principal'**
  String get sideMenuNavigationLabel;

  /// No description provided for @sideMenuAdminBadge.
  ///
  /// In es, this message translates to:
  /// **'ADMIN'**
  String get sideMenuAdminBadge;

  /// No description provided for @sideMenuAdminEnvironmentTitle.
  ///
  /// In es, this message translates to:
  /// **'Entorno de administración'**
  String get sideMenuAdminEnvironmentTitle;

  /// No description provided for @sideMenuAdminEnvironmentBody.
  ///
  /// In es, this message translates to:
  /// **'No muestra datos personales de los clientes de los comercios.'**
  String get sideMenuAdminEnvironmentBody;

  /// No description provided for @sideMenuMore.
  ///
  /// In es, this message translates to:
  /// **'Más'**
  String get sideMenuMore;

  /// No description provided for @sideMenuMoreTitle.
  ///
  /// In es, this message translates to:
  /// **'Más opciones'**
  String get sideMenuMoreTitle;

  /// No description provided for @sideMenuLogout.
  ///
  /// In es, this message translates to:
  /// **'Cerrar sesión'**
  String get sideMenuLogout;

  /// No description provided for @sideMenuLoadError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos cargar el menú.'**
  String get sideMenuLoadError;

  /// No description provided for @sideMenuRetry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get sideMenuRetry;

  /// No description provided for @sideMenuModuleNotAvailable.
  ///
  /// In es, this message translates to:
  /// **'Este módulo todavía no está disponible.'**
  String get sideMenuModuleNotAvailable;

  /// No description provided for @sideMenuSectionOperations.
  ///
  /// In es, this message translates to:
  /// **'Operaciones'**
  String get sideMenuSectionOperations;

  /// No description provided for @sideMenuSectionCustomers.
  ///
  /// In es, this message translates to:
  /// **'Clientes'**
  String get sideMenuSectionCustomers;

  /// No description provided for @sideMenuSectionMarketing.
  ///
  /// In es, this message translates to:
  /// **'Marketing'**
  String get sideMenuSectionMarketing;

  /// No description provided for @sideMenuSectionManagement.
  ///
  /// In es, this message translates to:
  /// **'Gestión'**
  String get sideMenuSectionManagement;

  /// No description provided for @sideMenuSectionCompanies.
  ///
  /// In es, this message translates to:
  /// **'Compañías'**
  String get sideMenuSectionCompanies;

  /// No description provided for @sideMenuSectionUsers.
  ///
  /// In es, this message translates to:
  /// **'Usuarios'**
  String get sideMenuSectionUsers;

  /// No description provided for @sideMenuSectionPlatform.
  ///
  /// In es, this message translates to:
  /// **'Plataforma'**
  String get sideMenuSectionPlatform;

  /// No description provided for @sideMenuItemDashboard.
  ///
  /// In es, this message translates to:
  /// **'Dashboard'**
  String get sideMenuItemDashboard;

  /// No description provided for @sideMenuItemSinpeVerification.
  ///
  /// In es, this message translates to:
  /// **'Verificación SINPE'**
  String get sideMenuItemSinpeVerification;

  /// No description provided for @sideMenuItemHistory.
  ///
  /// In es, this message translates to:
  /// **'Historial'**
  String get sideMenuItemHistory;

  /// No description provided for @sideMenuItemCustomerDirectory.
  ///
  /// In es, this message translates to:
  /// **'Directorio'**
  String get sideMenuItemCustomerDirectory;

  /// No description provided for @sideMenuItemCampaigns.
  ///
  /// In es, this message translates to:
  /// **'Campañas'**
  String get sideMenuItemCampaigns;

  /// No description provided for @sideMenuItemEmployees.
  ///
  /// In es, this message translates to:
  /// **'Empleados'**
  String get sideMenuItemEmployees;

  /// No description provided for @sideMenuItemReports.
  ///
  /// In es, this message translates to:
  /// **'Reportes'**
  String get sideMenuItemReports;

  /// No description provided for @sideMenuItemSettings.
  ///
  /// In es, this message translates to:
  /// **'Configuración'**
  String get sideMenuItemSettings;

  /// No description provided for @sideMenuItemCompanyList.
  ///
  /// In es, this message translates to:
  /// **'Listado'**
  String get sideMenuItemCompanyList;

  /// No description provided for @sideMenuItemCompanyCreate.
  ///
  /// In es, this message translates to:
  /// **'Crear compañía'**
  String get sideMenuItemCompanyCreate;

  /// No description provided for @sideMenuItemPlatformUsers.
  ///
  /// In es, this message translates to:
  /// **'Administradores y empleados'**
  String get sideMenuItemPlatformUsers;

  /// No description provided for @sideMenuItemLicenses.
  ///
  /// In es, this message translates to:
  /// **'Licencias'**
  String get sideMenuItemLicenses;

  /// No description provided for @sideMenuItemPlatformActivity.
  ///
  /// In es, this message translates to:
  /// **'Actividad'**
  String get sideMenuItemPlatformActivity;

  /// No description provided for @sideMenuShortHome.
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get sideMenuShortHome;

  /// No description provided for @sideMenuShortVerify.
  ///
  /// In es, this message translates to:
  /// **'Verificar'**
  String get sideMenuShortVerify;

  /// No description provided for @sideMenuShortCustomers.
  ///
  /// In es, this message translates to:
  /// **'Clientes'**
  String get sideMenuShortCustomers;

  /// No description provided for @sideMenuShortCompanies.
  ///
  /// In es, this message translates to:
  /// **'Compañías'**
  String get sideMenuShortCompanies;

  /// No description provided for @sideMenuTagPhase2.
  ///
  /// In es, this message translates to:
  /// **'Fase 2'**
  String get sideMenuTagPhase2;

  /// No description provided for @commonClearSearch.
  ///
  /// In es, this message translates to:
  /// **'Limpiar búsqueda'**
  String get commonClearSearch;

  /// No description provided for @sideMenuSearchCompaniesHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar compañías por nombre o ID'**
  String get sideMenuSearchCompaniesHint;

  /// No description provided for @sideMenuSearchCompaniesLabel.
  ///
  /// In es, this message translates to:
  /// **'Buscar compañías'**
  String get sideMenuSearchCompaniesLabel;

  /// No description provided for @sideMenuProfileMenu.
  ///
  /// In es, this message translates to:
  /// **'Menú de perfil'**
  String get sideMenuProfileMenu;

  /// No description provided for @commonRetry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get commonRetry;

  /// No description provided for @commonSystem.
  ///
  /// In es, this message translates to:
  /// **'Sistema'**
  String get commonSystem;

  /// No description provided for @commonLicensePlanBasic.
  ///
  /// In es, this message translates to:
  /// **'Básica'**
  String get commonLicensePlanBasic;

  /// No description provided for @commonLicensePlanPro.
  ///
  /// In es, this message translates to:
  /// **'Pro'**
  String get commonLicensePlanPro;

  /// No description provided for @commonLicensePlanEnterprise.
  ///
  /// In es, this message translates to:
  /// **'Empresa'**
  String get commonLicensePlanEnterprise;

  /// No description provided for @adminDashboardTitle.
  ///
  /// In es, this message translates to:
  /// **'Panel administrativo'**
  String get adminDashboardTitle;

  /// No description provided for @adminDashboardSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Estado de la plataforma · {date}'**
  String adminDashboardSubtitle(String date);

  /// Patrón de DateFormat para la fecha de hoy en el subtítulo. No se traduce palabra por palabra: es un formato.
  ///
  /// In es, this message translates to:
  /// **'EEEE d \'de\' MMMM'**
  String get adminDashboardDatePattern;

  /// No description provided for @adminDashboardLoadError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos cargar el panel. Revisá tu conexión e intentá de nuevo.'**
  String get adminDashboardLoadError;

  /// No description provided for @adminDashboardStatCompanies.
  ///
  /// In es, this message translates to:
  /// **'Compañías registradas'**
  String get adminDashboardStatCompanies;

  /// No description provided for @adminDashboardStatCompaniesDetail.
  ///
  /// In es, this message translates to:
  /// **'{active} activas · {suspended} suspendidas'**
  String adminDashboardStatCompaniesDetail(String active, String suspended);

  /// No description provided for @adminDashboardStatUsers.
  ///
  /// In es, this message translates to:
  /// **'Usuarios activos'**
  String get adminDashboardStatUsers;

  /// No description provided for @adminDashboardStatUsersDetail.
  ///
  /// In es, this message translates to:
  /// **'En todas las compañías'**
  String get adminDashboardStatUsersDetail;

  /// No description provided for @adminDashboardStatTransactions.
  ///
  /// In es, this message translates to:
  /// **'Transacciones procesadas'**
  String get adminDashboardStatTransactions;

  /// No description provided for @adminDashboardStatTransactionsDetail.
  ///
  /// In es, this message translates to:
  /// **'Acumulado de la plataforma'**
  String get adminDashboardStatTransactionsDetail;

  /// No description provided for @adminDashboardStatNewCompanies.
  ///
  /// In es, this message translates to:
  /// **'Compañías nuevas'**
  String get adminDashboardStatNewCompanies;

  /// No description provided for @adminDashboardStatNewCompaniesDetail.
  ///
  /// In es, this message translates to:
  /// **'Este mes'**
  String get adminDashboardStatNewCompaniesDetail;

  /// No description provided for @adminDashboardStatExpiringLicenses.
  ///
  /// In es, this message translates to:
  /// **'Licencias por vencer (30 días)'**
  String get adminDashboardStatExpiringLicenses;

  /// No description provided for @adminDashboardStatExpiringLicensesAction.
  ///
  /// In es, this message translates to:
  /// **'Ver licencias'**
  String get adminDashboardStatExpiringLicensesAction;

  /// No description provided for @adminDashboardStatBankDown.
  ///
  /// In es, this message translates to:
  /// **'Conexión bancaria caída'**
  String get adminDashboardStatBankDown;

  /// No description provided for @adminDashboardStatBankDownDetail.
  ///
  /// In es, this message translates to:
  /// **'Compañías activas sin monitoreo'**
  String get adminDashboardStatBankDownDetail;

  /// No description provided for @adminDashboardFollowUpsTitle.
  ///
  /// In es, this message translates to:
  /// **'Requieren seguimiento'**
  String get adminDashboardFollowUpsTitle;

  /// No description provided for @adminDashboardFollowUpsEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todo en orden.'**
  String get adminDashboardFollowUpsEmpty;

  /// No description provided for @adminDashboardFollowUpViewCompany.
  ///
  /// In es, this message translates to:
  /// **'Ver compañía'**
  String get adminDashboardFollowUpViewCompany;

  /// No description provided for @adminDashboardFollowUpLicenseExpiring.
  ///
  /// In es, this message translates to:
  /// **'{days, plural, =0{Licencia {plan} vence hoy · {date}} =1{Licencia {plan} vence en 1 día · {date}} other{Licencia {plan} vence en {days} días · {date}}}'**
  String adminDashboardFollowUpLicenseExpiring(
    int days,
    String plan,
    String date,
  );

  /// No description provided for @adminDashboardFollowUpLicenseExpired.
  ///
  /// In es, this message translates to:
  /// **'Licencia vencida: sus usuarios no pueden ingresar'**
  String get adminDashboardFollowUpLicenseExpired;

  /// No description provided for @adminDashboardFollowUpLicenseCancelled.
  ///
  /// In es, this message translates to:
  /// **'Licencia cancelada: sus usuarios no pueden ingresar'**
  String get adminDashboardFollowUpLicenseCancelled;

  /// No description provided for @adminDashboardFollowUpBank.
  ///
  /// In es, this message translates to:
  /// **'Conexión bancaria: {status}'**
  String adminDashboardFollowUpBank(String status);

  /// No description provided for @adminDashboardActivityTitle.
  ///
  /// In es, this message translates to:
  /// **'Actividad reciente'**
  String get adminDashboardActivityTitle;

  /// No description provided for @adminDashboardActivityViewAudit.
  ///
  /// In es, this message translates to:
  /// **'Ver auditoría'**
  String get adminDashboardActivityViewAudit;

  /// No description provided for @adminDashboardActivityEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay actividad registrada.'**
  String get adminDashboardActivityEmpty;

  /// No description provided for @auditActionLogin.
  ///
  /// In es, this message translates to:
  /// **'Inició sesión'**
  String get auditActionLogin;

  /// No description provided for @auditActionCompanyCreated.
  ///
  /// In es, this message translates to:
  /// **'Compañía creada'**
  String get auditActionCompanyCreated;

  /// No description provided for @auditActionCompanySuspended.
  ///
  /// In es, this message translates to:
  /// **'Compañía suspendida'**
  String get auditActionCompanySuspended;

  /// No description provided for @auditActionCompanyReactivated.
  ///
  /// In es, this message translates to:
  /// **'Compañía reactivada'**
  String get auditActionCompanyReactivated;

  /// No description provided for @auditActionAccessRevoked.
  ///
  /// In es, this message translates to:
  /// **'Acceso revocado'**
  String get auditActionAccessRevoked;

  /// No description provided for @auditActionUserCreated.
  ///
  /// In es, this message translates to:
  /// **'Usuario creado'**
  String get auditActionUserCreated;

  /// No description provided for @auditActionPasswordReset.
  ///
  /// In es, this message translates to:
  /// **'Contraseña restablecida'**
  String get auditActionPasswordReset;

  /// No description provided for @auditActionLicenseUpdated.
  ///
  /// In es, this message translates to:
  /// **'Licencia modificada'**
  String get auditActionLicenseUpdated;

  /// No description provided for @auditActionLicenseExpired.
  ///
  /// In es, this message translates to:
  /// **'Licencia vencida'**
  String get auditActionLicenseExpired;

  /// No description provided for @auditActionOther.
  ///
  /// In es, this message translates to:
  /// **'Acción registrada'**
  String get auditActionOther;

  /// No description provided for @commonCancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get commonCancel;

  /// No description provided for @commonLicenseStatusActive.
  ///
  /// In es, this message translates to:
  /// **'Activa'**
  String get commonLicenseStatusActive;

  /// No description provided for @commonLicenseStatusSuspended.
  ///
  /// In es, this message translates to:
  /// **'Suspendida'**
  String get commonLicenseStatusSuspended;

  /// No description provided for @commonLicenseStatusExpired.
  ///
  /// In es, this message translates to:
  /// **'Vencida'**
  String get commonLicenseStatusExpired;

  /// No description provided for @commonLicenseStatusCancelled.
  ///
  /// In es, this message translates to:
  /// **'Cancelada'**
  String get commonLicenseStatusCancelled;

  /// No description provided for @commonBankConnected.
  ///
  /// In es, this message translates to:
  /// **'Conectada'**
  String get commonBankConnected;

  /// No description provided for @commonBankSyncError.
  ///
  /// In es, this message translates to:
  /// **'Error de sincronización'**
  String get commonBankSyncError;

  /// No description provided for @commonBankExpired.
  ///
  /// In es, this message translates to:
  /// **'Autorización vencida'**
  String get commonBankExpired;

  /// No description provided for @commonBankDisconnected.
  ///
  /// In es, this message translates to:
  /// **'Desconectada'**
  String get commonBankDisconnected;

  /// No description provided for @commonBankNotConnected.
  ///
  /// In es, this message translates to:
  /// **'Sin conectar'**
  String get commonBankNotConnected;

  /// No description provided for @commonRelativeNow.
  ///
  /// In es, this message translates to:
  /// **'Ahora'**
  String get commonRelativeNow;

  /// No description provided for @commonRelativeMinutes.
  ///
  /// In es, this message translates to:
  /// **'Hace {minutes} min'**
  String commonRelativeMinutes(int minutes);

  /// No description provided for @commonRelativeToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy {time}'**
  String commonRelativeToday(String time);

  /// No description provided for @commonRelativeYesterday.
  ///
  /// In es, this message translates to:
  /// **'Ayer {time}'**
  String commonRelativeYesterday(String time);

  /// No description provided for @companiesTitle.
  ///
  /// In es, this message translates to:
  /// **'Compañías'**
  String get companiesTitle;

  /// No description provided for @companiesCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 compañía} other{{count} compañías}}'**
  String companiesCount(int count);

  /// No description provided for @companiesActiveCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 activa} other{{count} activas}}'**
  String companiesActiveCount(int count);

  /// No description provided for @companiesCreate.
  ///
  /// In es, this message translates to:
  /// **'Crear compañía'**
  String get companiesCreate;

  /// No description provided for @companiesFilterLabel.
  ///
  /// In es, this message translates to:
  /// **'Filtrar por estado'**
  String get companiesFilterLabel;

  /// No description provided for @companiesFilterAll.
  ///
  /// In es, this message translates to:
  /// **'Todas'**
  String get companiesFilterAll;

  /// No description provided for @companiesFilterActive.
  ///
  /// In es, this message translates to:
  /// **'Activas'**
  String get companiesFilterActive;

  /// No description provided for @companiesFilterSuspended.
  ///
  /// In es, this message translates to:
  /// **'Suspendidas'**
  String get companiesFilterSuspended;

  /// No description provided for @companiesSearchChip.
  ///
  /// In es, this message translates to:
  /// **'Búsqueda: {query}'**
  String companiesSearchChip(String query);

  /// No description provided for @companiesColumnCompany.
  ///
  /// In es, this message translates to:
  /// **'Compañía'**
  String get companiesColumnCompany;

  /// No description provided for @companiesColumnId.
  ///
  /// In es, this message translates to:
  /// **'ID'**
  String get companiesColumnId;

  /// No description provided for @companiesColumnStatus.
  ///
  /// In es, this message translates to:
  /// **'Estado'**
  String get companiesColumnStatus;

  /// No description provided for @companiesColumnLicense.
  ///
  /// In es, this message translates to:
  /// **'Licencia'**
  String get companiesColumnLicense;

  /// No description provided for @companiesColumnExpires.
  ///
  /// In es, this message translates to:
  /// **'Vence'**
  String get companiesColumnExpires;

  /// No description provided for @companiesColumnUsers.
  ///
  /// In es, this message translates to:
  /// **'Usuarios'**
  String get companiesColumnUsers;

  /// No description provided for @companiesColumnBank.
  ///
  /// In es, this message translates to:
  /// **'Conexión bancaria'**
  String get companiesColumnBank;

  /// No description provided for @companiesColumnActivity.
  ///
  /// In es, this message translates to:
  /// **'Actividad'**
  String get companiesColumnActivity;

  /// No description provided for @companiesColumnActions.
  ///
  /// In es, this message translates to:
  /// **'Acciones'**
  String get companiesColumnActions;

  /// No description provided for @companiesStatusActive.
  ///
  /// In es, this message translates to:
  /// **'Activa'**
  String get companiesStatusActive;

  /// No description provided for @companiesStatusSuspended.
  ///
  /// In es, this message translates to:
  /// **'Suspendida'**
  String get companiesStatusSuspended;

  /// No description provided for @companiesBankLocations.
  ///
  /// In es, this message translates to:
  /// **'{count} locales'**
  String companiesBankLocations(int count);

  /// No description provided for @companiesUsersCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 usuario} other{{count} usuarios}}'**
  String companiesUsersCount(int count);

  /// No description provided for @companiesNoActivity.
  ///
  /// In es, this message translates to:
  /// **'Sin actividad'**
  String get companiesNoActivity;

  /// No description provided for @companiesActionView.
  ///
  /// In es, this message translates to:
  /// **'Ver'**
  String get companiesActionView;

  /// No description provided for @companiesActionSuspend.
  ///
  /// In es, this message translates to:
  /// **'Suspender'**
  String get companiesActionSuspend;

  /// No description provided for @companiesActionReactivate.
  ///
  /// In es, this message translates to:
  /// **'Reactivar'**
  String get companiesActionReactivate;

  /// No description provided for @companiesActionRevoke.
  ///
  /// In es, this message translates to:
  /// **'Revocar accesos'**
  String get companiesActionRevoke;

  /// No description provided for @companiesMoreActions.
  ///
  /// In es, this message translates to:
  /// **'Más acciones'**
  String get companiesMoreActions;

  /// No description provided for @companiesSuspendTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Suspender {name}?'**
  String companiesSuspendTitle(String name);

  /// No description provided for @companiesSuspendBody.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{Nadie de {name} podrá ingresar. La verificación de SINPES se detiene hasta que la reactivés. Los datos se conservan.} =1{El usuario de {name} perderá acceso de inmediato. La verificación de SINPES se detiene hasta que la reactivés. Los datos se conservan.} other{Los {count} usuarios de {name} perderán acceso de inmediato. La verificación de SINPES se detiene hasta que la reactivés. Los datos se conservan.}}'**
  String companiesSuspendBody(int count, String name);

  /// No description provided for @companiesSuspendConfirm.
  ///
  /// In es, this message translates to:
  /// **'Suspender compañía'**
  String get companiesSuspendConfirm;

  /// No description provided for @companiesReactivateTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Reactivar {name}?'**
  String companiesReactivateTitle(String name);

  /// No description provided for @companiesReactivateBody.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{La compañía podrá volver a operar y se reanuda el monitoreo de SINPES.} =1{Su usuario podrá volver a ingresar y se reanuda el monitoreo de SINPES.} other{Sus {count} usuarios podrán volver a ingresar y se reanuda el monitoreo de SINPES.}}'**
  String companiesReactivateBody(int count);

  /// No description provided for @companiesReactivateConfirm.
  ///
  /// In es, this message translates to:
  /// **'Reactivar compañía'**
  String get companiesReactivateConfirm;

  /// No description provided for @companiesRevokeTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Revocar los accesos de {name}?'**
  String companiesRevokeTitle(String name);

  /// No description provided for @companiesRevokeBody.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{El usuario de {name} cerrará sesión de inmediato en todos sus dispositivos y deberá volver a ingresar.} other{Los {count} usuarios de {name} cerrarán sesión de inmediato en todos sus dispositivos y deberán volver a ingresar.}}'**
  String companiesRevokeBody(int count, String name);

  /// No description provided for @companiesRevokeConfirm.
  ///
  /// In es, this message translates to:
  /// **'Revocar accesos'**
  String get companiesRevokeConfirm;

  /// No description provided for @companiesSuspended.
  ///
  /// In es, this message translates to:
  /// **'{name} fue suspendida.'**
  String companiesSuspended(String name);

  /// No description provided for @companiesReactivated.
  ///
  /// In es, this message translates to:
  /// **'{name} fue reactivada.'**
  String companiesReactivated(String name);

  /// No description provided for @companiesRevoked.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{{name} no tenía sesiones abiertas.} =1{Se cerró la sesión de 1 usuario de {name}.} other{Se cerraron las sesiones de {count} usuarios de {name}.}}'**
  String companiesRevoked(int count, String name);

  /// No description provided for @companiesActionError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos completar la acción. Intentá de nuevo.'**
  String get companiesActionError;

  /// No description provided for @companiesEmpty.
  ///
  /// In es, this message translates to:
  /// **'No hay compañías con estos filtros.'**
  String get companiesEmpty;

  /// No description provided for @companiesLoadError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos cargar las compañías. Revisá tu conexión e intentá de nuevo.'**
  String get companiesLoadError;

  /// No description provided for @commonBack.
  ///
  /// In es, this message translates to:
  /// **'Atrás'**
  String get commonBack;

  /// No description provided for @commonNext.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get commonNext;

  /// No description provided for @companyCreateTitle.
  ///
  /// In es, this message translates to:
  /// **'Crear compañía'**
  String get companyCreateTitle;

  /// No description provided for @companyCreateSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Alta de un comercio nuevo con su licencia y su administrador inicial.'**
  String get companyCreateSubtitle;

  /// No description provided for @companyCreateStepBusiness.
  ///
  /// In es, this message translates to:
  /// **'Datos del negocio'**
  String get companyCreateStepBusiness;

  /// No description provided for @companyCreateStepLicense.
  ///
  /// In es, this message translates to:
  /// **'Licencia'**
  String get companyCreateStepLicense;

  /// No description provided for @companyCreateStepAdmin.
  ///
  /// In es, this message translates to:
  /// **'Administrador inicial'**
  String get companyCreateStepAdmin;

  /// No description provided for @companyCreateStepProgress.
  ///
  /// In es, this message translates to:
  /// **'Paso {current} de {total}'**
  String companyCreateStepProgress(int current, int total);

  /// No description provided for @companyCreateTradeName.
  ///
  /// In es, this message translates to:
  /// **'Nombre comercial'**
  String get companyCreateTradeName;

  /// No description provided for @companyCreateTradeNameHint.
  ///
  /// In es, this message translates to:
  /// **'Ej. Pulpería Doña Rosa'**
  String get companyCreateTradeNameHint;

  /// No description provided for @companyCreateLegalName.
  ///
  /// In es, this message translates to:
  /// **'Razón social'**
  String get companyCreateLegalName;

  /// No description provided for @companyCreateLegalNameHint.
  ///
  /// In es, this message translates to:
  /// **'Ej. Comercial Rosa S.A.'**
  String get companyCreateLegalNameHint;

  /// No description provided for @companyCreateLegalId.
  ///
  /// In es, this message translates to:
  /// **'Cédula jurídica'**
  String get companyCreateLegalId;

  /// No description provided for @companyCreateLegalIdHint.
  ///
  /// In es, this message translates to:
  /// **'3-101-123456'**
  String get companyCreateLegalIdHint;

  /// No description provided for @companyCreatePhone.
  ///
  /// In es, this message translates to:
  /// **'Teléfono'**
  String get companyCreatePhone;

  /// No description provided for @companyCreatePhoneHint.
  ///
  /// In es, this message translates to:
  /// **'2222-0000'**
  String get companyCreatePhoneHint;

  /// No description provided for @companyCreateEmail.
  ///
  /// In es, this message translates to:
  /// **'Correo'**
  String get companyCreateEmail;

  /// No description provided for @companyCreateEmailHint.
  ///
  /// In es, this message translates to:
  /// **'hola@comercio.cr'**
  String get companyCreateEmailHint;

  /// No description provided for @companyCreateAddress.
  ///
  /// In es, this message translates to:
  /// **'Dirección'**
  String get companyCreateAddress;

  /// No description provided for @companyCreatePlanLimits.
  ///
  /// In es, this message translates to:
  /// **'{users, plural, =1{Hasta 1 usuario} other{Hasta {users} usuarios}} · {locations, plural, =1{1 local} other{{locations} locales}}'**
  String companyCreatePlanLimits(int users, int locations);

  /// No description provided for @companyCreatePlanLabel.
  ///
  /// In es, this message translates to:
  /// **'Tipo de licencia'**
  String get companyCreatePlanLabel;

  /// No description provided for @companyCreateStart.
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get companyCreateStart;

  /// No description provided for @companyCreateEnd.
  ///
  /// In es, this message translates to:
  /// **'Vencimiento'**
  String get companyCreateEnd;

  /// No description provided for @companyCreateMaxUsers.
  ///
  /// In es, this message translates to:
  /// **'Usuarios permitidos'**
  String get companyCreateMaxUsers;

  /// No description provided for @companyCreateMaxLocations.
  ///
  /// In es, this message translates to:
  /// **'Locales permitidos'**
  String get companyCreateMaxLocations;

  /// No description provided for @companyCreateAdminName.
  ///
  /// In es, this message translates to:
  /// **'Nombre del administrador'**
  String get companyCreateAdminName;

  /// No description provided for @companyCreateAdminNameHint.
  ///
  /// In es, this message translates to:
  /// **'Ej. Rosa Quirós'**
  String get companyCreateAdminNameHint;

  /// No description provided for @companyCreateAdminEmail.
  ///
  /// In es, this message translates to:
  /// **'Correo'**
  String get companyCreateAdminEmail;

  /// No description provided for @companyCreateAdminEmailHint.
  ///
  /// In es, this message translates to:
  /// **'rosa@comercio.cr'**
  String get companyCreateAdminEmailHint;

  /// No description provided for @companyCreateAdminUsername.
  ///
  /// In es, this message translates to:
  /// **'Usuario'**
  String get companyCreateAdminUsername;

  /// No description provided for @companyCreateAdminUsernameHint.
  ///
  /// In es, this message translates to:
  /// **'rosa'**
  String get companyCreateAdminUsernameHint;

  /// No description provided for @companyCreateAdminNote.
  ///
  /// In es, this message translates to:
  /// **'Generamos una contraseña temporal para entregar manualmente. Se le pedirá cambiarla en el primer ingreso.'**
  String get companyCreateAdminNote;

  /// No description provided for @companyCreateSubmit.
  ///
  /// In es, this message translates to:
  /// **'Crear compañía'**
  String get companyCreateSubmit;

  /// No description provided for @companyCreateErrorRequired.
  ///
  /// In es, this message translates to:
  /// **'Este dato es obligatorio.'**
  String get companyCreateErrorRequired;

  /// No description provided for @companyCreateErrorLegalId.
  ///
  /// In es, this message translates to:
  /// **'Usá el formato 3-101-123456.'**
  String get companyCreateErrorLegalId;

  /// No description provided for @companyCreateErrorPhone.
  ///
  /// In es, this message translates to:
  /// **'El teléfono debe tener 8 dígitos.'**
  String get companyCreateErrorPhone;

  /// No description provided for @companyCreateErrorEmail.
  ///
  /// In es, this message translates to:
  /// **'El correo no parece válido.'**
  String get companyCreateErrorEmail;

  /// No description provided for @companyCreateErrorUsername.
  ///
  /// In es, this message translates to:
  /// **'Usá solo minúsculas, números y punto.'**
  String get companyCreateErrorUsername;

  /// No description provided for @companyCreateErrorEndBeforeStart.
  ///
  /// In es, this message translates to:
  /// **'El vencimiento debe ser posterior al inicio.'**
  String get companyCreateErrorEndBeforeStart;

  /// No description provided for @companyCreateErrorEndInPast.
  ///
  /// In es, this message translates to:
  /// **'El vencimiento debe ser una fecha futura.'**
  String get companyCreateErrorEndInPast;

  /// No description provided for @companyCreateErrorLimit.
  ///
  /// In es, this message translates to:
  /// **'Indicá un número mayor que 0.'**
  String get companyCreateErrorLimit;

  /// No description provided for @companyCreateErrorNameTaken.
  ///
  /// In es, this message translates to:
  /// **'Ya existe una compañía con ese nombre.'**
  String get companyCreateErrorNameTaken;

  /// No description provided for @companyCreateErrorLegalIdTaken.
  ///
  /// In es, this message translates to:
  /// **'Ya existe una compañía con esa cédula jurídica.'**
  String get companyCreateErrorLegalIdTaken;

  /// No description provided for @companyCreateErrorUsernameTaken.
  ///
  /// In es, this message translates to:
  /// **'Ese usuario ya existe. Probá con otro.'**
  String get companyCreateErrorUsernameTaken;

  /// No description provided for @companyCreateErrorGeneric.
  ///
  /// In es, this message translates to:
  /// **'No pudimos crear la compañía. Revisá tu conexión e intentá de nuevo.'**
  String get companyCreateErrorGeneric;

  /// No description provided for @companyCreateDoneTitle.
  ///
  /// In es, this message translates to:
  /// **'{name} quedó creada'**
  String companyCreateDoneTitle(String name);

  /// No description provided for @companyCreateDoneSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Entregá estas credenciales al administrador del comercio.'**
  String get companyCreateDoneSubtitle;

  /// No description provided for @companyCreateDoneAdmin.
  ///
  /// In es, this message translates to:
  /// **'Administrador'**
  String get companyCreateDoneAdmin;

  /// No description provided for @companyCreateDoneUsername.
  ///
  /// In es, this message translates to:
  /// **'Usuario'**
  String get companyCreateDoneUsername;

  /// No description provided for @companyCreateDonePassword.
  ///
  /// In es, this message translates to:
  /// **'Contraseña temporal'**
  String get companyCreateDonePassword;

  /// No description provided for @companyCreateDoneNote.
  ///
  /// In es, this message translates to:
  /// **'En el primer ingreso se le pedirá cambiar la contraseña. Entregala por un medio seguro: no se vuelve a mostrar.'**
  String get companyCreateDoneNote;

  /// No description provided for @companyCreateDoneCopy.
  ///
  /// In es, this message translates to:
  /// **'Copiar credenciales'**
  String get companyCreateDoneCopy;

  /// No description provided for @companyCreateDoneCopied.
  ///
  /// In es, this message translates to:
  /// **'Credenciales copiadas'**
  String get companyCreateDoneCopied;

  /// No description provided for @companyCreateDoneAnother.
  ///
  /// In es, this message translates to:
  /// **'Crear otra'**
  String get companyCreateDoneAnother;

  /// No description provided for @companyCreateDoneViewCompany.
  ///
  /// In es, this message translates to:
  /// **'Ver compañía'**
  String get companyCreateDoneViewCompany;

  /// No description provided for @companyCreateCredentialsText.
  ///
  /// In es, this message translates to:
  /// **'Usuario: {username} · Contraseña temporal: {password}'**
  String companyCreateCredentialsText(String username, String password);

  /// No description provided for @auditActionUserActivated.
  ///
  /// In es, this message translates to:
  /// **'Usuario activado'**
  String get auditActionUserActivated;

  /// No description provided for @auditActionUserDeactivated.
  ///
  /// In es, this message translates to:
  /// **'Usuario desactivado'**
  String get auditActionUserDeactivated;

  /// No description provided for @auditActionLicenseRenewed.
  ///
  /// In es, this message translates to:
  /// **'Licencia renovada'**
  String get auditActionLicenseRenewed;

  /// No description provided for @auditActionLicenseCancelled.
  ///
  /// In es, this message translates to:
  /// **'Licencia cancelada'**
  String get auditActionLicenseCancelled;

  /// No description provided for @auditActionBankReconnectRequested.
  ///
  /// In es, this message translates to:
  /// **'Aviso de reconexión enviado'**
  String get auditActionBankReconnectRequested;

  /// No description provided for @commonSaveChanges.
  ///
  /// In es, this message translates to:
  /// **'Guardar cambios'**
  String get commonSaveChanges;

  /// No description provided for @commonRoleAdmin.
  ///
  /// In es, this message translates to:
  /// **'Administrador'**
  String get commonRoleAdmin;

  /// No description provided for @commonRoleEmployee.
  ///
  /// In es, this message translates to:
  /// **'Empleado'**
  String get commonRoleEmployee;

  /// No description provided for @commonUserActive.
  ///
  /// In es, this message translates to:
  /// **'Activo'**
  String get commonUserActive;

  /// No description provided for @commonUserInactive.
  ///
  /// In es, this message translates to:
  /// **'Inactivo'**
  String get commonUserInactive;

  /// No description provided for @companyDetailBack.
  ///
  /// In es, this message translates to:
  /// **'Compañías'**
  String get companyDetailBack;

  /// No description provided for @companyDetailCreatedOn.
  ///
  /// In es, this message translates to:
  /// **'{code} · creada el {date}'**
  String companyDetailCreatedOn(String code, String date);

  /// No description provided for @companyDetailNotFound.
  ///
  /// In es, this message translates to:
  /// **'No encontramos esta compañía. Puede que el enlace esté mal escrito.'**
  String get companyDetailNotFound;

  /// No description provided for @companyDetailLoadError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos cargar la compañía. Revisá tu conexión e intentá de nuevo.'**
  String get companyDetailLoadError;

  /// No description provided for @companyDetailTabSummary.
  ///
  /// In es, this message translates to:
  /// **'Resumen'**
  String get companyDetailTabSummary;

  /// No description provided for @companyDetailTabUsers.
  ///
  /// In es, this message translates to:
  /// **'Usuarios'**
  String get companyDetailTabUsers;

  /// No description provided for @companyDetailTabBank.
  ///
  /// In es, this message translates to:
  /// **'Conexiones bancarias'**
  String get companyDetailTabBank;

  /// No description provided for @companyDetailTabLicense.
  ///
  /// In es, this message translates to:
  /// **'Licencia'**
  String get companyDetailTabLicense;

  /// No description provided for @companyDetailTabActivity.
  ///
  /// In es, this message translates to:
  /// **'Actividad'**
  String get companyDetailTabActivity;

  /// No description provided for @companyDetailStatTransactions.
  ///
  /// In es, this message translates to:
  /// **'Transacciones procesadas'**
  String get companyDetailStatTransactions;

  /// No description provided for @companyDetailStatCustomers.
  ///
  /// In es, this message translates to:
  /// **'Clientes registrados'**
  String get companyDetailStatCustomers;

  /// No description provided for @companyDetailStatActiveUsers.
  ///
  /// In es, this message translates to:
  /// **'Usuarios activos'**
  String get companyDetailStatActiveUsers;

  /// No description provided for @companyDetailStatLocations.
  ///
  /// In es, this message translates to:
  /// **'Locales'**
  String get companyDetailStatLocations;

  /// No description provided for @companyDetailStatLastActivity.
  ///
  /// In es, this message translates to:
  /// **'Última actividad'**
  String get companyDetailStatLastActivity;

  /// No description provided for @companyDetailOfLimit.
  ///
  /// In es, this message translates to:
  /// **'{used} de {limit}'**
  String companyDetailOfLimit(int used, int limit);

  /// No description provided for @companyDetailPrivacyNote.
  ///
  /// In es, this message translates to:
  /// **'Por privacidad, este panel muestra solo métricas agregadas. Los datos personales de los clientes del comercio no son visibles para SINPE VERIFY.'**
  String get companyDetailPrivacyNote;

  /// No description provided for @companyDetailUsersEmpty.
  ///
  /// In es, this message translates to:
  /// **'Sin usuarios.'**
  String get companyDetailUsersEmpty;

  /// No description provided for @companyDetailUserPending.
  ///
  /// In es, this message translates to:
  /// **'Pendiente de primer ingreso'**
  String get companyDetailUserPending;

  /// No description provided for @companyDetailUserLastAccess.
  ///
  /// In es, this message translates to:
  /// **'Último acceso {when}'**
  String companyDetailUserLastAccess(String when);

  /// No description provided for @companyDetailUserNeverAccessed.
  ///
  /// In es, this message translates to:
  /// **'Sin accesos'**
  String get companyDetailUserNeverAccessed;

  /// No description provided for @companyDetailResetPassword.
  ///
  /// In es, this message translates to:
  /// **'Restablecer clave'**
  String get companyDetailResetPassword;

  /// No description provided for @companyDetailDeactivate.
  ///
  /// In es, this message translates to:
  /// **'Desactivar'**
  String get companyDetailDeactivate;

  /// No description provided for @companyDetailActivate.
  ///
  /// In es, this message translates to:
  /// **'Activar'**
  String get companyDetailActivate;

  /// No description provided for @companyDetailResetTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Restablecer la contraseña de {name}?'**
  String companyDetailResetTitle(String name);

  /// No description provided for @companyDetailResetBody.
  ///
  /// In es, this message translates to:
  /// **'Se generará una contraseña temporal para entregar manualmente. {firstName} deberá cambiarla al ingresar.'**
  String companyDetailResetBody(String firstName);

  /// No description provided for @companyDetailResetConfirm.
  ///
  /// In es, this message translates to:
  /// **'Restablecer'**
  String get companyDetailResetConfirm;

  /// No description provided for @companyDetailResetDoneTitle.
  ///
  /// In es, this message translates to:
  /// **'Contraseña restablecida'**
  String get companyDetailResetDoneTitle;

  /// No description provided for @companyDetailResetDoneBody.
  ///
  /// In es, this message translates to:
  /// **'Entregá estas credenciales a {name}.'**
  String companyDetailResetDoneBody(String name);

  /// No description provided for @companyDetailDeactivateTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Desactivar a {name}?'**
  String companyDetailDeactivateTitle(String name);

  /// No description provided for @companyDetailDeactivateBody.
  ///
  /// In es, this message translates to:
  /// **'{name} ({company}) no podrá ingresar desde ahora. Su historial se conserva.'**
  String companyDetailDeactivateBody(String name, String company);

  /// No description provided for @companyDetailActivateTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Activar a {name}?'**
  String companyDetailActivateTitle(String name);

  /// No description provided for @companyDetailActivateBody.
  ///
  /// In es, this message translates to:
  /// **'{name} podrá volver a ingresar.'**
  String companyDetailActivateBody(String name);

  /// No description provided for @companyDetailUserDeactivated.
  ///
  /// In es, this message translates to:
  /// **'{name} fue desactivado.'**
  String companyDetailUserDeactivated(String name);

  /// No description provided for @companyDetailUserActivated.
  ///
  /// In es, this message translates to:
  /// **'{name} fue activado.'**
  String companyDetailUserActivated(String name);

  /// No description provided for @companyDetailBankTitle.
  ///
  /// In es, this message translates to:
  /// **'Locales y correos bancarios'**
  String get companyDetailBankTitle;

  /// No description provided for @companyDetailBankLimit.
  ///
  /// In es, this message translates to:
  /// **'{used} de {limit} locales permitidos · licencia {plan}'**
  String companyDetailBankLimit(int used, int limit, String plan);

  /// No description provided for @companyDetailBankNoEmail.
  ///
  /// In es, this message translates to:
  /// **'sin correo'**
  String get companyDetailBankNoEmail;

  /// No description provided for @companyDetailBankSynced.
  ///
  /// In es, this message translates to:
  /// **'{status} · {when}'**
  String companyDetailBankSynced(String status, String when);

  /// No description provided for @companyDetailBankHint.
  ///
  /// In es, this message translates to:
  /// **'El cambio de correo lo hace el Administrador del comercio desde su Configuración.'**
  String get companyDetailBankHint;

  /// No description provided for @companyDetailBankAskReconnect.
  ///
  /// In es, this message translates to:
  /// **'Avisar al comercio que reconecte'**
  String get companyDetailBankAskReconnect;

  /// No description provided for @companyDetailBankAskSent.
  ///
  /// In es, this message translates to:
  /// **'Aviso enviado a los administradores de {name}.'**
  String companyDetailBankAskSent(String name);

  /// No description provided for @companyDetailBankNoLocations.
  ///
  /// In es, this message translates to:
  /// **'Esta compañía todavía no tiene locales.'**
  String get companyDetailBankNoLocations;

  /// No description provided for @companyDetailLicenseTitle.
  ///
  /// In es, this message translates to:
  /// **'Licencia'**
  String get companyDetailLicenseTitle;

  /// No description provided for @companyDetailLicensePeriod.
  ///
  /// In es, this message translates to:
  /// **'Desde {start} · vence {end}'**
  String companyDetailLicensePeriod(String start, String end);

  /// No description provided for @companyDetailLicenseCancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar licencia'**
  String get companyDetailLicenseCancel;

  /// No description provided for @companyDetailLicenseRenew.
  ///
  /// In es, this message translates to:
  /// **'Renovar 12 meses'**
  String get companyDetailLicenseRenew;

  /// No description provided for @companyDetailLicenseSaved.
  ///
  /// In es, this message translates to:
  /// **'Licencia actualizada.'**
  String get companyDetailLicenseSaved;

  /// No description provided for @companyDetailLicenseRenewed.
  ///
  /// In es, this message translates to:
  /// **'Licencia de {name} renovada hasta el {date}.'**
  String companyDetailLicenseRenewed(String name, String date);

  /// No description provided for @companyDetailLicenseCancelled.
  ///
  /// In es, this message translates to:
  /// **'Licencia de {name} cancelada.'**
  String companyDetailLicenseCancelled(String name);

  /// No description provided for @companyDetailLicenseCancelTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cancelar la licencia de {name}?'**
  String companyDetailLicenseCancelTitle(String name);

  /// No description provided for @companyDetailLicenseCancelBody.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{Nadie de {name} podrá ingresar hasta que se emita una licencia nueva.} =1{El usuario activo de {name} perderá acceso de inmediato y no podrá ingresar hasta que se emita una licencia nueva.} other{Los {count} usuarios activos de {name} perderán acceso de inmediato y no podrán ingresar hasta que se emita una licencia nueva.}}'**
  String companyDetailLicenseCancelBody(int count, String name);

  /// No description provided for @companyDetailLicenseErrorUsersBelow.
  ///
  /// In es, this message translates to:
  /// **'No puede ser menor que los usuarios activos ({count}).'**
  String companyDetailLicenseErrorUsersBelow(int count);

  /// No description provided for @companyDetailLicenseErrorLocationsBelow.
  ///
  /// In es, this message translates to:
  /// **'No puede ser menor que los locales actuales ({count}).'**
  String companyDetailLicenseErrorLocationsBelow(int count);

  /// No description provided for @companyDetailLicenseErrorEnd.
  ///
  /// In es, this message translates to:
  /// **'El vencimiento debe ser posterior al inicio.'**
  String get companyDetailLicenseErrorEnd;

  /// No description provided for @companyDetailActivityEmpty.
  ///
  /// In es, this message translates to:
  /// **'Sin actividad registrada para esta compañía.'**
  String get companyDetailActivityEmpty;

  /// No description provided for @commonClose.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get commonClose;

  /// No description provided for @auditActionUserUpdated.
  ///
  /// In es, this message translates to:
  /// **'Usuario actualizado'**
  String get auditActionUserUpdated;

  /// No description provided for @auditActionSessionsRevoked.
  ///
  /// In es, this message translates to:
  /// **'Sesiones revocadas'**
  String get auditActionSessionsRevoked;

  /// No description provided for @commonCredentialsUsername.
  ///
  /// In es, this message translates to:
  /// **'Usuario'**
  String get commonCredentialsUsername;

  /// No description provided for @commonCredentialsPassword.
  ///
  /// In es, this message translates to:
  /// **'Contraseña temporal'**
  String get commonCredentialsPassword;

  /// No description provided for @commonCredentialsDeliverTo.
  ///
  /// In es, this message translates to:
  /// **'Entregá estas credenciales a {name}.'**
  String commonCredentialsDeliverTo(String name);

  /// No description provided for @commonCredentialsNote.
  ///
  /// In es, this message translates to:
  /// **'En el primer ingreso se le pedirá cambiar la contraseña. Entregala por un medio seguro: no se vuelve a mostrar.'**
  String get commonCredentialsNote;

  /// No description provided for @commonCredentialsCopy.
  ///
  /// In es, this message translates to:
  /// **'Copiar credenciales'**
  String get commonCredentialsCopy;

  /// No description provided for @commonCredentialsCopied.
  ///
  /// In es, this message translates to:
  /// **'Credenciales copiadas'**
  String get commonCredentialsCopied;

  /// No description provided for @commonCredentialsText.
  ///
  /// In es, this message translates to:
  /// **'Usuario: {username} · Contraseña temporal: {password}'**
  String commonCredentialsText(String username, String password);

  /// No description provided for @platformUsersTitle.
  ///
  /// In es, this message translates to:
  /// **'Usuarios'**
  String get platformUsersTitle;

  /// No description provided for @platformUsersSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Administradores y empleados de todas las compañías.'**
  String get platformUsersSubtitle;

  /// No description provided for @platformUsersCreate.
  ///
  /// In es, this message translates to:
  /// **'Crear usuario'**
  String get platformUsersCreate;

  /// No description provided for @platformUsersSearchHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar por nombre, usuario, correo o compañía'**
  String get platformUsersSearchHint;

  /// No description provided for @platformUsersSearchLabel.
  ///
  /// In es, this message translates to:
  /// **'Buscar usuarios'**
  String get platformUsersSearchLabel;

  /// No description provided for @platformUsersTabAdmins.
  ///
  /// In es, this message translates to:
  /// **'Administradores'**
  String get platformUsersTabAdmins;

  /// No description provided for @platformUsersTabEmployees.
  ///
  /// In es, this message translates to:
  /// **'Empleados'**
  String get platformUsersTabEmployees;

  /// No description provided for @platformUsersColumnName.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get platformUsersColumnName;

  /// No description provided for @platformUsersColumnUsername.
  ///
  /// In es, this message translates to:
  /// **'Usuario'**
  String get platformUsersColumnUsername;

  /// No description provided for @platformUsersColumnCompany.
  ///
  /// In es, this message translates to:
  /// **'Compañía'**
  String get platformUsersColumnCompany;

  /// No description provided for @platformUsersColumnStatus.
  ///
  /// In es, this message translates to:
  /// **'Estado'**
  String get platformUsersColumnStatus;

  /// No description provided for @platformUsersColumnLastAccess.
  ///
  /// In es, this message translates to:
  /// **'Último acceso'**
  String get platformUsersColumnLastAccess;

  /// No description provided for @platformUsersColumnActions.
  ///
  /// In es, this message translates to:
  /// **'Acciones'**
  String get platformUsersColumnActions;

  /// No description provided for @platformUsersLastAccessPending.
  ///
  /// In es, this message translates to:
  /// **'Primer ingreso pendiente'**
  String get platformUsersLastAccessPending;

  /// No description provided for @platformUsersLastAccessNever.
  ///
  /// In es, this message translates to:
  /// **'Sin accesos'**
  String get platformUsersLastAccessNever;

  /// No description provided for @platformUsersActionEdit.
  ///
  /// In es, this message translates to:
  /// **'Editar'**
  String get platformUsersActionEdit;

  /// No description provided for @platformUsersActionReset.
  ///
  /// In es, this message translates to:
  /// **'Restablecer clave'**
  String get platformUsersActionReset;

  /// No description provided for @platformUsersActionRevoke.
  ///
  /// In es, this message translates to:
  /// **'Revocar sesiones'**
  String get platformUsersActionRevoke;

  /// No description provided for @platformUsersActionDeactivate.
  ///
  /// In es, this message translates to:
  /// **'Desactivar'**
  String get platformUsersActionDeactivate;

  /// No description provided for @platformUsersActionActivate.
  ///
  /// In es, this message translates to:
  /// **'Activar'**
  String get platformUsersActionActivate;

  /// No description provided for @platformUsersMoreActions.
  ///
  /// In es, this message translates to:
  /// **'Más acciones'**
  String get platformUsersMoreActions;

  /// No description provided for @platformUsersEmpty.
  ///
  /// In es, this message translates to:
  /// **'No hay usuarios con estos filtros.'**
  String get platformUsersEmpty;

  /// No description provided for @platformUsersLoadError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos cargar los usuarios. Revisá tu conexión e intentá de nuevo.'**
  String get platformUsersLoadError;

  /// No description provided for @platformUsersSheetCreateTitle.
  ///
  /// In es, this message translates to:
  /// **'Crear usuario'**
  String get platformUsersSheetCreateTitle;

  /// No description provided for @platformUsersSheetEditTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar usuario'**
  String get platformUsersSheetEditTitle;

  /// No description provided for @platformUsersFieldName.
  ///
  /// In es, this message translates to:
  /// **'Nombre completo'**
  String get platformUsersFieldName;

  /// No description provided for @platformUsersFieldNameHint.
  ///
  /// In es, this message translates to:
  /// **'Ej. Rosa Quirós'**
  String get platformUsersFieldNameHint;

  /// No description provided for @platformUsersFieldEmail.
  ///
  /// In es, this message translates to:
  /// **'Correo'**
  String get platformUsersFieldEmail;

  /// No description provided for @platformUsersFieldEmailHint.
  ///
  /// In es, this message translates to:
  /// **'rosa@comercio.cr'**
  String get platformUsersFieldEmailHint;

  /// No description provided for @platformUsersFieldUsername.
  ///
  /// In es, this message translates to:
  /// **'Usuario'**
  String get platformUsersFieldUsername;

  /// No description provided for @platformUsersFieldUsernameHint.
  ///
  /// In es, this message translates to:
  /// **'rosa'**
  String get platformUsersFieldUsernameHint;

  /// No description provided for @platformUsersFieldCompany.
  ///
  /// In es, this message translates to:
  /// **'Compañía asignada'**
  String get platformUsersFieldCompany;

  /// No description provided for @platformUsersFieldCompanyHint.
  ///
  /// In es, this message translates to:
  /// **'Elegí una compañía'**
  String get platformUsersFieldCompanyHint;

  /// No description provided for @platformUsersFieldRole.
  ///
  /// In es, this message translates to:
  /// **'Rol'**
  String get platformUsersFieldRole;

  /// No description provided for @platformUsersRoleAdminDesc.
  ///
  /// In es, this message translates to:
  /// **'Gestiona empleados, configuración y categorías de su compañía.'**
  String get platformUsersRoleAdminDesc;

  /// No description provided for @platformUsersRoleEmployeeDesc.
  ///
  /// In es, this message translates to:
  /// **'Verifica pagos y consulta clientes.'**
  String get platformUsersRoleEmployeeDesc;

  /// No description provided for @platformUsersEmployeeNote.
  ///
  /// In es, this message translates to:
  /// **'El empleado queda asignado a todos los locales de la compañía. Su Administrador puede ajustarlos después.'**
  String get platformUsersEmployeeNote;

  /// No description provided for @platformUsersErrorRequired.
  ///
  /// In es, this message translates to:
  /// **'Este dato es obligatorio.'**
  String get platformUsersErrorRequired;

  /// No description provided for @platformUsersErrorEmail.
  ///
  /// In es, this message translates to:
  /// **'El correo no parece válido.'**
  String get platformUsersErrorEmail;

  /// No description provided for @platformUsersErrorUsername.
  ///
  /// In es, this message translates to:
  /// **'Usá solo minúsculas, números y punto.'**
  String get platformUsersErrorUsername;

  /// No description provided for @platformUsersErrorUsernameTaken.
  ///
  /// In es, this message translates to:
  /// **'Ese usuario ya existe. Probá con otro.'**
  String get platformUsersErrorUsernameTaken;

  /// No description provided for @platformUsersErrorUserLimit.
  ///
  /// In es, this message translates to:
  /// **'La licencia de esta compañía permite {max} usuarios activos.'**
  String platformUsersErrorUserLimit(int max);

  /// No description provided for @platformUsersErrorGeneric.
  ///
  /// In es, this message translates to:
  /// **'No pudimos guardar el usuario. Intentá de nuevo.'**
  String get platformUsersErrorGeneric;

  /// No description provided for @platformUsersSaved.
  ///
  /// In es, this message translates to:
  /// **'Cambios guardados.'**
  String get platformUsersSaved;

  /// No description provided for @platformUsersCreatedTitle.
  ///
  /// In es, this message translates to:
  /// **'Usuario creado'**
  String get platformUsersCreatedTitle;

  /// No description provided for @platformUsersResetTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Restablecer la contraseña de {name}?'**
  String platformUsersResetTitle(String name);

  /// No description provided for @platformUsersResetBody.
  ///
  /// In es, this message translates to:
  /// **'Se generará una contraseña temporal para entregar manualmente. {firstName} deberá cambiarla al ingresar.'**
  String platformUsersResetBody(String firstName);

  /// No description provided for @platformUsersResetConfirm.
  ///
  /// In es, this message translates to:
  /// **'Restablecer'**
  String get platformUsersResetConfirm;

  /// No description provided for @platformUsersResetDoneTitle.
  ///
  /// In es, this message translates to:
  /// **'Contraseña restablecida'**
  String get platformUsersResetDoneTitle;

  /// No description provided for @platformUsersDeactivateTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Desactivar a {name}?'**
  String platformUsersDeactivateTitle(String name);

  /// No description provided for @platformUsersDeactivateBody.
  ///
  /// In es, this message translates to:
  /// **'{name} ({company}) no podrá ingresar desde ahora. Su historial se conserva.'**
  String platformUsersDeactivateBody(String name, String company);

  /// No description provided for @platformUsersActivateTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Activar a {name}?'**
  String platformUsersActivateTitle(String name);

  /// No description provided for @platformUsersActivateBody.
  ///
  /// In es, this message translates to:
  /// **'{name} podrá volver a ingresar.'**
  String platformUsersActivateBody(String name);

  /// No description provided for @platformUsersDeactivated.
  ///
  /// In es, this message translates to:
  /// **'{name} fue desactivado.'**
  String platformUsersDeactivated(String name);

  /// No description provided for @platformUsersActivated.
  ///
  /// In es, this message translates to:
  /// **'{name} fue activado.'**
  String platformUsersActivated(String name);

  /// No description provided for @platformUsersRevokeTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cerrar las sesiones de {name}?'**
  String platformUsersRevokeTitle(String name);

  /// No description provided for @platformUsersRevokeBody.
  ///
  /// In es, this message translates to:
  /// **'{name} cerrará sesión de inmediato en todos sus dispositivos y deberá volver a ingresar.'**
  String platformUsersRevokeBody(String name);

  /// No description provided for @platformUsersRevokeConfirm.
  ///
  /// In es, this message translates to:
  /// **'Revocar sesiones'**
  String get platformUsersRevokeConfirm;

  /// No description provided for @platformUsersRevoked.
  ///
  /// In es, this message translates to:
  /// **'Se cerraron las sesiones de {name}.'**
  String platformUsersRevoked(String name);

  /// No description provided for @platformUsersActionError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos completar la acción. Intentá de nuevo.'**
  String get platformUsersActionError;

  /// No description provided for @sideMenuShortUsers.
  ///
  /// In es, this message translates to:
  /// **'Usuarios'**
  String get sideMenuShortUsers;

  /// No description provided for @commonLicenseExpiresIn.
  ///
  /// In es, this message translates to:
  /// **'{days, plural, =0{Vence hoy} =1{Vence en 1 día} other{Vence en {days} días}}'**
  String commonLicenseExpiresIn(int days);

  /// No description provided for @commonLicensePillLabeled.
  ///
  /// In es, this message translates to:
  /// **'Licencia {status}'**
  String commonLicensePillLabeled(String status);

  /// No description provided for @licensesTitle.
  ///
  /// In es, this message translates to:
  /// **'Licencias'**
  String get licensesTitle;

  /// No description provided for @licensesSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Ordenadas por vencimiento. Las que vencen en 30 días o menos aparecen resaltadas.'**
  String get licensesSubtitle;

  /// No description provided for @licensesColumnCompany.
  ///
  /// In es, this message translates to:
  /// **'Compañía'**
  String get licensesColumnCompany;

  /// No description provided for @licensesColumnPlan.
  ///
  /// In es, this message translates to:
  /// **'Tipo'**
  String get licensesColumnPlan;

  /// No description provided for @licensesColumnStatus.
  ///
  /// In es, this message translates to:
  /// **'Estado'**
  String get licensesColumnStatus;

  /// No description provided for @licensesColumnStart.
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get licensesColumnStart;

  /// No description provided for @licensesColumnEnd.
  ///
  /// In es, this message translates to:
  /// **'Vence'**
  String get licensesColumnEnd;

  /// No description provided for @licensesColumnRemaining.
  ///
  /// In es, this message translates to:
  /// **'Restante'**
  String get licensesColumnRemaining;

  /// No description provided for @licensesColumnUsers.
  ///
  /// In es, this message translates to:
  /// **'Usuarios'**
  String get licensesColumnUsers;

  /// No description provided for @licensesColumnLocations.
  ///
  /// In es, this message translates to:
  /// **'Locales'**
  String get licensesColumnLocations;

  /// No description provided for @licensesColumnActions.
  ///
  /// In es, this message translates to:
  /// **'Acciones'**
  String get licensesColumnActions;

  /// No description provided for @licensesDaysLeft.
  ///
  /// In es, this message translates to:
  /// **'{days, plural, =0{Vence hoy} =1{1 día} other{{days} días}}'**
  String licensesDaysLeft(int days);

  /// No description provided for @licensesExpiredAgo.
  ///
  /// In es, this message translates to:
  /// **'{days, plural, =1{Venció hace 1 día} other{Venció hace {days} días}}'**
  String licensesExpiredAgo(int days);

  /// No description provided for @licensesNoRemaining.
  ///
  /// In es, this message translates to:
  /// **'—'**
  String get licensesNoRemaining;

  /// No description provided for @licensesLimits.
  ///
  /// In es, this message translates to:
  /// **'{users, plural, =1{1 usuario} other{{users} usuarios}} · {locations, plural, =1{1 local} other{{locations} locales}}'**
  String licensesLimits(int users, int locations);

  /// No description provided for @licensesPeriod.
  ///
  /// In es, this message translates to:
  /// **'{start} – {end}'**
  String licensesPeriod(String start, String end);

  /// No description provided for @licensesActionRenew.
  ///
  /// In es, this message translates to:
  /// **'Renovar'**
  String get licensesActionRenew;

  /// No description provided for @licensesActionEdit.
  ///
  /// In es, this message translates to:
  /// **'Editar'**
  String get licensesActionEdit;

  /// No description provided for @licensesRenewTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Renovar la licencia de {name}?'**
  String licensesRenewTitle(String name);

  /// No description provided for @licensesRenewBody.
  ///
  /// In es, this message translates to:
  /// **'Se suma un año: la licencia {plan} quedará activa hasta el {date}.'**
  String licensesRenewBody(String plan, String date);

  /// No description provided for @licensesRenewConfirm.
  ///
  /// In es, this message translates to:
  /// **'Renovar 12 meses'**
  String get licensesRenewConfirm;

  /// No description provided for @licensesRenewed.
  ///
  /// In es, this message translates to:
  /// **'Licencia de {name} renovada hasta el {date}.'**
  String licensesRenewed(String name, String date);

  /// No description provided for @licensesActionError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos renovar la licencia. Intentá de nuevo.'**
  String get licensesActionError;

  /// No description provided for @licensesEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay licencias.'**
  String get licensesEmpty;

  /// No description provided for @licensesLoadError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos cargar las licencias. Revisá tu conexión e intentá de nuevo.'**
  String get licensesLoadError;

  /// No description provided for @licensesCardPeriod.
  ///
  /// In es, this message translates to:
  /// **'Vigencia'**
  String get licensesCardPeriod;

  /// No description provided for @licensesCardLimits.
  ///
  /// In es, this message translates to:
  /// **'Límites'**
  String get licensesCardLimits;

  /// No description provided for @platformActivityTitle.
  ///
  /// In es, this message translates to:
  /// **'Actividad'**
  String get platformActivityTitle;

  /// No description provided for @platformActivitySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Registro de auditoría del panel administrativo.'**
  String get platformActivitySubtitle;

  /// No description provided for @platformActivityFilterLabel.
  ///
  /// In es, this message translates to:
  /// **'Filtrar por acción'**
  String get platformActivityFilterLabel;

  /// No description provided for @platformActivityFilterAll.
  ///
  /// In es, this message translates to:
  /// **'Todas las acciones'**
  String get platformActivityFilterAll;

  /// No description provided for @platformActivityColumnAction.
  ///
  /// In es, this message translates to:
  /// **'Acción'**
  String get platformActivityColumnAction;

  /// No description provided for @platformActivityColumnDetail.
  ///
  /// In es, this message translates to:
  /// **'Detalle'**
  String get platformActivityColumnDetail;

  /// No description provided for @platformActivityColumnActor.
  ///
  /// In es, this message translates to:
  /// **'Actor'**
  String get platformActivityColumnActor;

  /// No description provided for @platformActivityColumnDate.
  ///
  /// In es, this message translates to:
  /// **'Fecha y hora'**
  String get platformActivityColumnDate;

  /// No description provided for @platformActivityEmpty.
  ///
  /// In es, this message translates to:
  /// **'Sin registros.'**
  String get platformActivityEmpty;

  /// No description provided for @platformActivityLoadMore.
  ///
  /// In es, this message translates to:
  /// **'Cargar más'**
  String get platformActivityLoadMore;

  /// No description provided for @platformActivityShowing.
  ///
  /// In es, this message translates to:
  /// **'Mostrando {shown} de {total}'**
  String platformActivityShowing(int shown, int total);

  /// No description provided for @platformActivityLoadError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos cargar la actividad. Revisá tu conexión e intentá de nuevo.'**
  String get platformActivityLoadError;

  /// No description provided for @auditActionSettingsUpdated.
  ///
  /// In es, this message translates to:
  /// **'Configuración actualizada'**
  String get auditActionSettingsUpdated;

  /// No description provided for @commonDiscard.
  ///
  /// In es, this message translates to:
  /// **'Descartar'**
  String get commonDiscard;

  /// No description provided for @commonSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get commonSave;

  /// No description provided for @platformSettingsTitle.
  ///
  /// In es, this message translates to:
  /// **'Configuración de la plataforma'**
  String get platformSettingsTitle;

  /// No description provided for @platformSettingsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Aplica a todas las compañías.'**
  String get platformSettingsSubtitle;

  /// No description provided for @platformSettingsSupportSection.
  ///
  /// In es, this message translates to:
  /// **'Soporte'**
  String get platformSettingsSupportSection;

  /// No description provided for @platformSettingsSupportHint.
  ///
  /// In es, this message translates to:
  /// **'Aparecen en los mensajes de bloqueo del ingreso (licencia vencida, compañía suspendida, usuario desactivado).'**
  String get platformSettingsSupportHint;

  /// No description provided for @platformSettingsSupportEmail.
  ///
  /// In es, this message translates to:
  /// **'Correo de soporte'**
  String get platformSettingsSupportEmail;

  /// No description provided for @platformSettingsSupportEmailHint.
  ///
  /// In es, this message translates to:
  /// **'soporte@sinpeverify.cr'**
  String get platformSettingsSupportEmailHint;

  /// No description provided for @platformSettingsSupportPhone.
  ///
  /// In es, this message translates to:
  /// **'Teléfono de soporte'**
  String get platformSettingsSupportPhone;

  /// No description provided for @platformSettingsSupportPhoneHint.
  ///
  /// In es, this message translates to:
  /// **'4000-1234'**
  String get platformSettingsSupportPhoneHint;

  /// No description provided for @platformSettingsLicensesSection.
  ///
  /// In es, this message translates to:
  /// **'Licencias'**
  String get platformSettingsLicensesSection;

  /// No description provided for @platformSettingsWarningDays.
  ///
  /// In es, this message translates to:
  /// **'Avisar vencimientos con (días)'**
  String get platformSettingsWarningDays;

  /// No description provided for @platformSettingsAutoBlock.
  ///
  /// In es, this message translates to:
  /// **'Bloquear el acceso al vencer la licencia'**
  String get platformSettingsAutoBlock;

  /// No description provided for @platformSettingsAutoBlockDesc.
  ///
  /// In es, this message translates to:
  /// **'Los usuarios ven el aviso de licencia vencida al ingresar.'**
  String get platformSettingsAutoBlockDesc;

  /// No description provided for @platformSettingsNotifyAdmins.
  ///
  /// In es, this message translates to:
  /// **'Avisar a los administradores de comercio antes del vencimiento'**
  String get platformSettingsNotifyAdmins;

  /// No description provided for @platformSettingsNotifyAdminsDesc.
  ///
  /// In es, this message translates to:
  /// **'Se envía según los días configurados.'**
  String get platformSettingsNotifyAdminsDesc;

  /// No description provided for @platformSettingsSecuritySection.
  ///
  /// In es, this message translates to:
  /// **'Seguridad'**
  String get platformSettingsSecuritySection;

  /// No description provided for @platformSettingsTwoFactor.
  ///
  /// In es, this message translates to:
  /// **'Exigir verificación en dos pasos al Super Admin'**
  String get platformSettingsTwoFactor;

  /// No description provided for @platformSettingsTwoFactorDesc.
  ///
  /// In es, this message translates to:
  /// **'Recomendado para cuentas del equipo SINPE VERIFY.'**
  String get platformSettingsTwoFactorDesc;

  /// No description provided for @platformSettingsLastUpdate.
  ///
  /// In es, this message translates to:
  /// **'Última actualización: {who} · {when}'**
  String platformSettingsLastUpdate(String who, String when);

  /// No description provided for @platformSettingsErrorRequired.
  ///
  /// In es, this message translates to:
  /// **'Este dato es obligatorio.'**
  String get platformSettingsErrorRequired;

  /// No description provided for @platformSettingsErrorEmail.
  ///
  /// In es, this message translates to:
  /// **'El correo no parece válido.'**
  String get platformSettingsErrorEmail;

  /// No description provided for @platformSettingsErrorPhone.
  ///
  /// In es, this message translates to:
  /// **'El teléfono debe tener 8 dígitos.'**
  String get platformSettingsErrorPhone;

  /// No description provided for @platformSettingsErrorDays.
  ///
  /// In es, this message translates to:
  /// **'Indicá un número entre 1 y 90.'**
  String get platformSettingsErrorDays;

  /// No description provided for @platformSettingsSaved.
  ///
  /// In es, this message translates to:
  /// **'Configuración guardada.'**
  String get platformSettingsSaved;

  /// No description provided for @platformSettingsSaveError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos guardar la configuración. Intentá de nuevo.'**
  String get platformSettingsSaveError;

  /// No description provided for @platformSettingsLoadError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos cargar la configuración. Revisá tu conexión e intentá de nuevo.'**
  String get platformSettingsLoadError;

  /// No description provided for @platformSettingsTwoFactorOffTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Quitar la verificación en dos pasos?'**
  String get platformSettingsTwoFactorOffTitle;

  /// No description provided for @platformSettingsTwoFactorOffBody.
  ///
  /// In es, this message translates to:
  /// **'Las cuentas del equipo SINPE VERIFY podrán ingresar solo con su contraseña. Si una se filtra, quien la tenga entra al panel de todas las compañías.'**
  String get platformSettingsTwoFactorOffBody;

  /// No description provided for @platformSettingsAutoBlockOffTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Dejar de bloquear al vencer la licencia?'**
  String get platformSettingsAutoBlockOffTitle;

  /// No description provided for @platformSettingsAutoBlockOffBody.
  ///
  /// In es, this message translates to:
  /// **'Las compañías con la licencia vencida van a seguir entrando y usando la plataforma hasta que las suspendás a mano.'**
  String get platformSettingsAutoBlockOffBody;

  /// No description provided for @platformSettingsConfirmSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar de todas formas'**
  String get platformSettingsConfirmSave;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
