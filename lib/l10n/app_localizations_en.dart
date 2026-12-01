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

  @override
  String get loginErrorInvalidCredentials => 'Incorrect username or password.';

  @override
  String get roleSuperAdmin => 'Super Admin';

  @override
  String get roleAdmin => 'Administrator';

  @override
  String get roleEmployee => 'Employee';

  @override
  String get sideMenuNavigationLabel => 'Main menu';

  @override
  String get sideMenuAdminBadge => 'ADMIN';

  @override
  String get sideMenuAdminEnvironmentTitle => 'Administration environment';

  @override
  String get sideMenuAdminEnvironmentBody =>
      'Does not show personal data of the merchants\' customers.';

  @override
  String get sideMenuMore => 'More';

  @override
  String get sideMenuMoreTitle => 'More options';

  @override
  String get sideMenuLogout => 'Sign out';

  @override
  String get sideMenuLoadError => 'We couldn\'t load the menu.';

  @override
  String get sideMenuRetry => 'Retry';

  @override
  String get sideMenuModuleNotAvailable => 'This module is not available yet.';

  @override
  String get sideMenuSectionOperations => 'Operations';

  @override
  String get sideMenuSectionCustomers => 'Customers';

  @override
  String get sideMenuSectionMarketing => 'Marketing';

  @override
  String get sideMenuSectionManagement => 'Management';

  @override
  String get sideMenuSectionCompanies => 'Companies';

  @override
  String get sideMenuSectionUsers => 'Users';

  @override
  String get sideMenuSectionPlatform => 'Platform';

  @override
  String get sideMenuItemDashboard => 'Dashboard';

  @override
  String get sideMenuItemSinpeVerification => 'SINPE verification';

  @override
  String get sideMenuItemHistory => 'History';

  @override
  String get sideMenuItemCustomerDirectory => 'Directory';

  @override
  String get sideMenuItemCampaigns => 'Campaigns';

  @override
  String get sideMenuItemEmployees => 'Employees';

  @override
  String get sideMenuItemReports => 'Reports';

  @override
  String get sideMenuItemSettings => 'Settings';

  @override
  String get sideMenuItemCompanyList => 'List';

  @override
  String get sideMenuItemCompanyCreate => 'Create company';

  @override
  String get sideMenuItemPlatformUsers => 'Administrators and employees';

  @override
  String get sideMenuItemLicenses => 'Licenses';

  @override
  String get sideMenuItemPlatformActivity => 'Activity';

  @override
  String get sideMenuShortHome => 'Home';

  @override
  String get sideMenuShortVerify => 'Verify';

  @override
  String get sideMenuShortCustomers => 'Customers';

  @override
  String get sideMenuShortCompanies => 'Companies';

  @override
  String get sideMenuTagPhase2 => 'Phase 2';

  @override
  String get commonClearSearch => 'Clear search';

  @override
  String get sideMenuSearchCompaniesHint => 'Search companies by name or ID';

  @override
  String get sideMenuSearchCompaniesLabel => 'Search companies';

  @override
  String get sideMenuProfileMenu => 'Profile menu';
}
