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
