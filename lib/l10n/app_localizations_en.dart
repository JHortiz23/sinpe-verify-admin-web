// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Sinpe Verify Admin';

  @override
  String get loginHeadline =>
      'Payment verification and smart customer management.';

  @override
  String get loginDescription =>
      'Automate your SINPE verification, avoid fake receipts and get to know your customers better.';

  @override
  String get loginFeatureBankNotification =>
      'Every payment is confirmed with the bank notification';

  @override
  String get loginFeatureAutoCustomers =>
      'Your customers register themselves with their first SINPE';

  @override
  String get loginFeatureAlerts => 'Duplicate and unusual amount alerts';

  @override
  String get loginTitle => 'Sign in';

  @override
  String get loginSubtitle => 'Use the username your administrator gave you.';

  @override
  String get loginUsernameLabel => 'Username';

  @override
  String get loginUsernameHint => 'E.g. ana';

  @override
  String get loginUsernameRequired => 'Enter your username';

  @override
  String get loginUsernameInvalid =>
      'Username can only contain lowercase letters, numbers and dots';

  @override
  String get loginPasswordLabel => 'Password';

  @override
  String get loginPasswordRequired => 'Enter your password';

  @override
  String get commonShowPassword => 'Show password';

  @override
  String get commonHidePassword => 'Hide password';

  @override
  String get loginRememberMe => 'Remember me on this device';

  @override
  String get loginForgotPassword => 'Forgot your password?';

  @override
  String get loginForgotPasswordMessage =>
      'Your administrator can reset it and give you a temporary password. You will have to change it when you sign in.';

  @override
  String get loginForgotPasswordClose => 'Got it';

  @override
  String get loginSubmit => 'Sign in';
}
