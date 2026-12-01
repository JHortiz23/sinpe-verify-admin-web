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

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonSystem => 'System';

  @override
  String get commonLicensePlanBasic => 'Basic';

  @override
  String get commonLicensePlanPro => 'Pro';

  @override
  String get commonLicensePlanEnterprise => 'Enterprise';

  @override
  String get adminDashboardTitle => 'Admin panel';

  @override
  String adminDashboardSubtitle(String date) {
    return 'Platform status · $date';
  }

  @override
  String get adminDashboardDatePattern => 'EEEE, MMMM d';

  @override
  String get adminDashboardLoadError =>
      'We couldn\'t load the panel. Check your connection and try again.';

  @override
  String get adminDashboardStatCompanies => 'Registered companies';

  @override
  String adminDashboardStatCompaniesDetail(String active, String suspended) {
    return '$active active · $suspended suspended';
  }

  @override
  String get adminDashboardStatUsers => 'Active users';

  @override
  String get adminDashboardStatUsersDetail => 'Across all companies';

  @override
  String get adminDashboardStatTransactions => 'Processed transactions';

  @override
  String get adminDashboardStatTransactionsDetail => 'Platform total';

  @override
  String get adminDashboardStatNewCompanies => 'New companies';

  @override
  String get adminDashboardStatNewCompaniesDetail => 'This month';

  @override
  String get adminDashboardStatExpiringLicenses =>
      'Licenses expiring (30 days)';

  @override
  String get adminDashboardStatExpiringLicensesAction => 'View licenses';

  @override
  String get adminDashboardStatBankDown => 'Bank connection down';

  @override
  String get adminDashboardStatBankDownDetail =>
      'Active companies without monitoring';

  @override
  String get adminDashboardFollowUpsTitle => 'Needs follow-up';

  @override
  String get adminDashboardFollowUpsEmpty => 'All good.';

  @override
  String get adminDashboardFollowUpViewCompany => 'View company';

  @override
  String adminDashboardFollowUpLicenseExpiring(
    int days,
    String plan,
    String date,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$plan license expires in $days days · $date',
      one: '$plan license expires in 1 day · $date',
      zero: '$plan license expires today · $date',
    );
    return '$_temp0';
  }

  @override
  String get adminDashboardFollowUpLicenseExpired =>
      'License expired: its users can\'t sign in';

  @override
  String get adminDashboardFollowUpLicenseCancelled =>
      'License cancelled: its users can\'t sign in';

  @override
  String adminDashboardFollowUpBank(String status) {
    return 'Bank connection: $status';
  }

  @override
  String get adminDashboardBankExpired => 'authorization expired';

  @override
  String get adminDashboardBankDisconnected => 'disconnected';

  @override
  String get adminDashboardBankSyncError => 'sync error';

  @override
  String get adminDashboardBankNotConnected => 'not connected';

  @override
  String get adminDashboardActivityTitle => 'Recent activity';

  @override
  String get adminDashboardActivityViewAudit => 'View audit log';

  @override
  String get adminDashboardActivityEmpty => 'No activity yet.';

  @override
  String adminDashboardActivityToday(String time) {
    return 'Today $time';
  }

  @override
  String get auditActionLogin => 'Signed in';

  @override
  String get auditActionCompanyCreated => 'Company created';

  @override
  String get auditActionCompanySuspended => 'Company suspended';

  @override
  String get auditActionCompanyReactivated => 'Company reactivated';

  @override
  String get auditActionAccessRevoked => 'Access revoked';

  @override
  String get auditActionUserCreated => 'User created';

  @override
  String get auditActionPasswordReset => 'Password reset';

  @override
  String get auditActionLicenseUpdated => 'License updated';

  @override
  String get auditActionLicenseExpired => 'License expired';

  @override
  String get auditActionOther => 'Action recorded';
}
