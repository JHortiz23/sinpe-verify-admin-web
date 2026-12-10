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
  String get adminDashboardActivityTitle => 'Recent activity';

  @override
  String get adminDashboardActivityViewAudit => 'View audit log';

  @override
  String get adminDashboardActivityEmpty => 'No activity yet.';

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

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonLicenseStatusActive => 'Active';

  @override
  String get commonLicenseStatusSuspended => 'Suspended';

  @override
  String get commonLicenseStatusExpired => 'Expired';

  @override
  String get commonLicenseStatusCancelled => 'Cancelled';

  @override
  String get commonBankConnected => 'Connected';

  @override
  String get commonBankSyncError => 'Sync error';

  @override
  String get commonBankExpired => 'Authorization expired';

  @override
  String get commonBankDisconnected => 'Disconnected';

  @override
  String get commonBankNotConnected => 'Not connected';

  @override
  String get commonRelativeNow => 'Now';

  @override
  String commonRelativeMinutes(int minutes) {
    return '$minutes min ago';
  }

  @override
  String commonRelativeToday(String time) {
    return 'Today $time';
  }

  @override
  String commonRelativeYesterday(String time) {
    return 'Yesterday $time';
  }

  @override
  String get companiesTitle => 'Companies';

  @override
  String companiesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count companies',
      one: '1 company',
    );
    return '$_temp0';
  }

  @override
  String companiesActiveCount(int count) {
    return '$count active';
  }

  @override
  String get companiesCreate => 'Create company';

  @override
  String get companiesFilterLabel => 'Filter by status';

  @override
  String get companiesFilterAll => 'All';

  @override
  String get companiesFilterActive => 'Active';

  @override
  String get companiesFilterSuspended => 'Suspended';

  @override
  String companiesSearchChip(String query) {
    return 'Search: $query';
  }

  @override
  String get companiesColumnCompany => 'Company';

  @override
  String get companiesColumnId => 'ID';

  @override
  String get companiesColumnStatus => 'Status';

  @override
  String get companiesColumnLicense => 'License';

  @override
  String get companiesColumnExpires => 'Expires';

  @override
  String get companiesColumnUsers => 'Users';

  @override
  String get companiesColumnBank => 'Bank connection';

  @override
  String get companiesColumnActivity => 'Activity';

  @override
  String get companiesColumnActions => 'Actions';

  @override
  String get companiesStatusActive => 'Active';

  @override
  String get companiesStatusSuspended => 'Suspended';

  @override
  String companiesBankLocations(int count) {
    return '$count locations';
  }

  @override
  String companiesUsersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count users',
      one: '1 user',
    );
    return '$_temp0';
  }

  @override
  String get companiesNoActivity => 'No activity';

  @override
  String get companiesActionView => 'View';

  @override
  String get companiesActionSuspend => 'Suspend';

  @override
  String get companiesActionReactivate => 'Reactivate';

  @override
  String get companiesActionRevoke => 'Revoke access';

  @override
  String get companiesMoreActions => 'More actions';

  @override
  String companiesSuspendTitle(String name) {
    return 'Suspend $name?';
  }

  @override
  String companiesSuspendBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'The $count users at $name will lose access immediately. SINPE verification stops until you reactivate it. Data is kept.',
      one:
          'The user at $name will lose access immediately. SINPE verification stops until you reactivate it. Data is kept.',
      zero:
          'No one at $name will be able to sign in. SINPE verification stops until you reactivate it. Data is kept.',
    );
    return '$_temp0';
  }

  @override
  String get companiesSuspendConfirm => 'Suspend company';

  @override
  String companiesReactivateTitle(String name) {
    return 'Reactivate $name?';
  }

  @override
  String companiesReactivateBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Its $count users can sign in again and SINPE monitoring resumes.',
      one: 'Its user can sign in again and SINPE monitoring resumes.',
      zero: 'The company can operate again and SINPE monitoring resumes.',
    );
    return '$_temp0';
  }

  @override
  String get companiesReactivateConfirm => 'Reactivate company';

  @override
  String companiesRevokeTitle(String name) {
    return 'Revoke access for $name?';
  }

  @override
  String companiesRevokeBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'The $count users at $name will be signed out immediately on every device and must sign in again.',
      one:
          'The user at $name will be signed out immediately on every device and must sign in again.',
    );
    return '$_temp0';
  }

  @override
  String get companiesRevokeConfirm => 'Revoke access';

  @override
  String companiesSuspended(String name) {
    return '$name was suspended.';
  }

  @override
  String companiesReactivated(String name) {
    return '$name was reactivated.';
  }

  @override
  String companiesRevoked(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Signed out $count users at $name.',
      one: 'Signed out 1 user at $name.',
      zero: '$name had no open sessions.',
    );
    return '$_temp0';
  }

  @override
  String get companiesActionError =>
      'We couldn\'t complete the action. Try again.';

  @override
  String get companiesEmpty => 'No companies match these filters.';

  @override
  String get companiesLoadError =>
      'We couldn\'t load the companies. Check your connection and try again.';

  @override
  String get commonBack => 'Back';

  @override
  String get commonNext => 'Next';

  @override
  String get companyCreateTitle => 'Create company';

  @override
  String get companyCreateSubtitle =>
      'Set up a new merchant with its license and its initial administrator.';

  @override
  String get companyCreateStepBusiness => 'Business details';

  @override
  String get companyCreateStepLicense => 'License';

  @override
  String get companyCreateStepAdmin => 'Initial administrator';

  @override
  String companyCreateStepProgress(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get companyCreateTradeName => 'Trade name';

  @override
  String get companyCreateTradeNameHint => 'e.g. Pulpería Doña Rosa';

  @override
  String get companyCreateLegalName => 'Legal name';

  @override
  String get companyCreateLegalNameHint => 'e.g. Comercial Rosa S.A.';

  @override
  String get companyCreateLegalId => 'Legal ID';

  @override
  String get companyCreateLegalIdHint => '3-101-123456';

  @override
  String get companyCreatePhone => 'Phone';

  @override
  String get companyCreatePhoneHint => '2222-0000';

  @override
  String get companyCreateEmail => 'Email';

  @override
  String get companyCreateEmailHint => 'hello@business.cr';

  @override
  String get companyCreateAddress => 'Address';

  @override
  String companyCreatePlanLimits(int users, int locations) {
    String _temp0 = intl.Intl.pluralLogic(
      users,
      locale: localeName,
      other: 'Up to $users users',
      one: 'Up to 1 user',
    );
    String _temp1 = intl.Intl.pluralLogic(
      locations,
      locale: localeName,
      other: '$locations locations',
      one: '1 location',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get companyCreatePlanLabel => 'License type';

  @override
  String get companyCreateStart => 'Start';

  @override
  String get companyCreateEnd => 'Expiration';

  @override
  String get companyCreateMaxUsers => 'Allowed users';

  @override
  String get companyCreateMaxLocations => 'Allowed locations';

  @override
  String get companyCreateAdminName => 'Administrator name';

  @override
  String get companyCreateAdminNameHint => 'e.g. Rosa Quirós';

  @override
  String get companyCreateAdminEmail => 'Email';

  @override
  String get companyCreateAdminEmailHint => 'rosa@business.cr';

  @override
  String get companyCreateAdminUsername => 'Username';

  @override
  String get companyCreateAdminUsernameHint => 'rosa';

  @override
  String get companyCreateAdminNote =>
      'We generate a temporary password for you to hand over. They\'ll be asked to change it on first sign-in.';

  @override
  String get companyCreateSubmit => 'Create company';

  @override
  String get companyCreateErrorRequired => 'This field is required.';

  @override
  String get companyCreateErrorLegalId => 'Use the format 3-101-123456.';

  @override
  String get companyCreateErrorPhone => 'The phone must have 8 digits.';

  @override
  String get companyCreateErrorEmail => 'That email doesn\'t look valid.';

  @override
  String get companyCreateErrorUsername =>
      'Use only lowercase letters, numbers and dots.';

  @override
  String get companyCreateErrorEndBeforeStart =>
      'Expiration must be after the start date.';

  @override
  String get companyCreateErrorEndInPast => 'Expiration must be a future date.';

  @override
  String get companyCreateErrorLimit => 'Enter a number greater than 0.';

  @override
  String get companyCreateErrorNameTaken =>
      'A company with that name already exists.';

  @override
  String get companyCreateErrorLegalIdTaken =>
      'A company with that legal ID already exists.';

  @override
  String get companyCreateErrorUsernameTaken =>
      'That username already exists. Try another one.';

  @override
  String get companyCreateErrorGeneric =>
      'We couldn\'t create the company. Check your connection and try again.';

  @override
  String companyCreateDoneTitle(String name) {
    return '$name was created';
  }

  @override
  String get companyCreateDoneSubtitle =>
      'Hand these credentials to the merchant\'s administrator.';

  @override
  String get companyCreateDoneAdmin => 'Administrator';

  @override
  String get companyCreateDoneUsername => 'Username';

  @override
  String get companyCreateDonePassword => 'Temporary password';

  @override
  String get companyCreateDoneNote =>
      'They\'ll be asked to change the password on first sign-in. Share it through a secure channel: it won\'t be shown again.';

  @override
  String get companyCreateDoneCopy => 'Copy credentials';

  @override
  String get companyCreateDoneCopied => 'Credentials copied';

  @override
  String get companyCreateDoneAnother => 'Create another';

  @override
  String get companyCreateDoneViewCompany => 'View company';

  @override
  String companyCreateCredentialsText(String username, String password) {
    return 'Username: $username · Temporary password: $password';
  }

  @override
  String get auditActionUserActivated => 'User activated';

  @override
  String get auditActionUserDeactivated => 'User deactivated';

  @override
  String get auditActionLicenseRenewed => 'License renewed';

  @override
  String get auditActionLicenseCancelled => 'License cancelled';

  @override
  String get auditActionBankReconnectRequested => 'Reconnect request sent';

  @override
  String get commonSaveChanges => 'Save changes';

  @override
  String get commonRoleAdmin => 'Administrator';

  @override
  String get commonRoleEmployee => 'Employee';

  @override
  String get commonUserActive => 'Active';

  @override
  String get commonUserInactive => 'Inactive';

  @override
  String get companyDetailBack => 'Companies';

  @override
  String companyDetailCreatedOn(String code, String date) {
    return '$code · created on $date';
  }

  @override
  String get companyDetailNotFound =>
      'We couldn\'t find this company. The link may be wrong.';

  @override
  String get companyDetailLoadError =>
      'We couldn\'t load the company. Check your connection and try again.';

  @override
  String get companyDetailTabSummary => 'Summary';

  @override
  String get companyDetailTabUsers => 'Users';

  @override
  String get companyDetailTabBank => 'Bank connections';

  @override
  String get companyDetailTabLicense => 'License';

  @override
  String get companyDetailTabActivity => 'Activity';

  @override
  String get companyDetailStatTransactions => 'Processed transactions';

  @override
  String get companyDetailStatCustomers => 'Registered customers';

  @override
  String get companyDetailStatActiveUsers => 'Active users';

  @override
  String get companyDetailStatLocations => 'Locations';

  @override
  String get companyDetailStatLastActivity => 'Last activity';

  @override
  String companyDetailOfLimit(int used, int limit) {
    return '$used of $limit';
  }

  @override
  String get companyDetailPrivacyNote =>
      'For privacy, this panel shows aggregate metrics only. The merchant\'s customers\' personal data isn\'t visible to SINPE VERIFY.';

  @override
  String get companyDetailUsersEmpty => 'No users.';

  @override
  String get companyDetailUserPending => 'First sign-in pending';

  @override
  String companyDetailUserLastAccess(String when) {
    return 'Last access $when';
  }

  @override
  String get companyDetailUserNeverAccessed => 'Never signed in';

  @override
  String get companyDetailResetPassword => 'Reset password';

  @override
  String get companyDetailDeactivate => 'Deactivate';

  @override
  String get companyDetailActivate => 'Activate';

  @override
  String companyDetailResetTitle(String name) {
    return 'Reset $name\'s password?';
  }

  @override
  String companyDetailResetBody(String firstName) {
    return 'A temporary password will be generated for you to hand over. $firstName must change it on sign-in.';
  }

  @override
  String get companyDetailResetConfirm => 'Reset';

  @override
  String get companyDetailResetDoneTitle => 'Password reset';

  @override
  String companyDetailResetDoneBody(String name) {
    return 'Hand these credentials to $name.';
  }

  @override
  String companyDetailDeactivateTitle(String name) {
    return 'Deactivate $name?';
  }

  @override
  String companyDetailDeactivateBody(String name, String company) {
    return '$name ($company) won\'t be able to sign in from now on. Their history is kept.';
  }

  @override
  String companyDetailActivateTitle(String name) {
    return 'Activate $name?';
  }

  @override
  String companyDetailActivateBody(String name) {
    return '$name will be able to sign in again.';
  }

  @override
  String companyDetailUserDeactivated(String name) {
    return '$name was deactivated.';
  }

  @override
  String companyDetailUserActivated(String name) {
    return '$name was activated.';
  }

  @override
  String get companyDetailBankTitle => 'Locations and bank emails';

  @override
  String companyDetailBankLimit(int used, int limit, String plan) {
    return '$used of $limit allowed locations · $plan license';
  }

  @override
  String get companyDetailBankNoEmail => 'no email';

  @override
  String companyDetailBankSynced(String status, String when) {
    return '$status · $when';
  }

  @override
  String get companyDetailBankHint =>
      'The merchant\'s Administrator changes the email from their Settings.';

  @override
  String get companyDetailBankAskReconnect => 'Ask the merchant to reconnect';

  @override
  String companyDetailBankAskSent(String name) {
    return 'Notice sent to $name\'s administrators.';
  }

  @override
  String get companyDetailBankNoLocations =>
      'This company has no locations yet.';

  @override
  String get companyDetailLicenseTitle => 'License';

  @override
  String companyDetailLicensePeriod(String start, String end) {
    return 'From $start · expires $end';
  }

  @override
  String get companyDetailLicenseCancel => 'Cancel license';

  @override
  String get companyDetailLicenseRenew => 'Renew 12 months';

  @override
  String get companyDetailLicenseSaved => 'License updated.';

  @override
  String companyDetailLicenseRenewed(String name, String date) {
    return '$name\'s license renewed until $date.';
  }

  @override
  String companyDetailLicenseCancelled(String name) {
    return '$name\'s license cancelled.';
  }

  @override
  String companyDetailLicenseCancelTitle(String name) {
    return 'Cancel $name\'s license?';
  }

  @override
  String companyDetailLicenseCancelBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'The $count active users at $name will lose access immediately and can\'t sign in until a new license is issued.',
      one:
          'The active user at $name will lose access immediately and can\'t sign in until a new license is issued.',
      zero:
          'No one at $name will be able to sign in until a new license is issued.',
    );
    return '$_temp0';
  }

  @override
  String companyDetailLicenseErrorUsersBelow(int count) {
    return 'Can\'t be lower than the active users ($count).';
  }

  @override
  String companyDetailLicenseErrorLocationsBelow(int count) {
    return 'Can\'t be lower than the current locations ($count).';
  }

  @override
  String get companyDetailLicenseErrorEnd =>
      'Expiration must be after the start date.';

  @override
  String get companyDetailActivityEmpty =>
      'No activity recorded for this company.';

  @override
  String get commonClose => 'Close';

  @override
  String get auditActionUserUpdated => 'User updated';

  @override
  String get auditActionSessionsRevoked => 'Sessions revoked';

  @override
  String get commonCredentialsUsername => 'Username';

  @override
  String get commonCredentialsPassword => 'Temporary password';

  @override
  String commonCredentialsDeliverTo(String name) {
    return 'Hand these credentials to $name.';
  }

  @override
  String get commonCredentialsNote =>
      'They\'ll be asked to change the password on first sign-in. Share it through a secure channel: it won\'t be shown again.';

  @override
  String get commonCredentialsCopy => 'Copy credentials';

  @override
  String get commonCredentialsCopied => 'Credentials copied';

  @override
  String commonCredentialsText(String username, String password) {
    return 'Username: $username · Temporary password: $password';
  }

  @override
  String get platformUsersTitle => 'Users';

  @override
  String get platformUsersSubtitle =>
      'Administrators and employees of every company.';

  @override
  String get platformUsersCreate => 'Create user';

  @override
  String get platformUsersSearchHint =>
      'Search by name, username, email or company';

  @override
  String get platformUsersSearchLabel => 'Search users';

  @override
  String get platformUsersTabAdmins => 'Administrators';

  @override
  String get platformUsersTabEmployees => 'Employees';

  @override
  String get platformUsersColumnName => 'Name';

  @override
  String get platformUsersColumnUsername => 'Username';

  @override
  String get platformUsersColumnCompany => 'Company';

  @override
  String get platformUsersColumnStatus => 'Status';

  @override
  String get platformUsersColumnLastAccess => 'Last access';

  @override
  String get platformUsersColumnActions => 'Actions';

  @override
  String get platformUsersLastAccessPending => 'First sign-in pending';

  @override
  String get platformUsersLastAccessNever => 'Never signed in';

  @override
  String get platformUsersActionEdit => 'Edit';

  @override
  String get platformUsersActionReset => 'Reset password';

  @override
  String get platformUsersActionRevoke => 'Revoke sessions';

  @override
  String get platformUsersActionDeactivate => 'Deactivate';

  @override
  String get platformUsersActionActivate => 'Activate';

  @override
  String get platformUsersMoreActions => 'More actions';

  @override
  String get platformUsersEmpty => 'No users match these filters.';

  @override
  String get platformUsersLoadError =>
      'We couldn\'t load the users. Check your connection and try again.';

  @override
  String get platformUsersSheetCreateTitle => 'Create user';

  @override
  String get platformUsersSheetEditTitle => 'Edit user';

  @override
  String get platformUsersFieldName => 'Full name';

  @override
  String get platformUsersFieldNameHint => 'e.g. Rosa Quirós';

  @override
  String get platformUsersFieldEmail => 'Email';

  @override
  String get platformUsersFieldEmailHint => 'rosa@business.cr';

  @override
  String get platformUsersFieldUsername => 'Username';

  @override
  String get platformUsersFieldUsernameHint => 'rosa';

  @override
  String get platformUsersFieldCompany => 'Assigned company';

  @override
  String get platformUsersFieldCompanyHint => 'Choose a company';

  @override
  String get platformUsersFieldRole => 'Role';

  @override
  String get platformUsersRoleAdminDesc =>
      'Manages employees, settings and categories of their company.';

  @override
  String get platformUsersRoleEmployeeDesc =>
      'Verifies payments and looks up customers.';

  @override
  String get platformUsersEmployeeNote =>
      'The employee is assigned to every location of the company. Their Administrator can adjust this later.';

  @override
  String get platformUsersErrorRequired => 'This field is required.';

  @override
  String get platformUsersErrorEmail => 'That email doesn\'t look valid.';

  @override
  String get platformUsersErrorUsername =>
      'Use only lowercase letters, numbers and dots.';

  @override
  String get platformUsersErrorUsernameTaken =>
      'That username already exists. Try another one.';

  @override
  String platformUsersErrorUserLimit(int max) {
    return 'This company\'s license allows $max active users.';
  }

  @override
  String get platformUsersErrorGeneric =>
      'We couldn\'t save the user. Try again.';

  @override
  String get platformUsersSaved => 'Changes saved.';

  @override
  String get platformUsersCreatedTitle => 'User created';

  @override
  String platformUsersResetTitle(String name) {
    return 'Reset $name\'s password?';
  }

  @override
  String platformUsersResetBody(String firstName) {
    return 'A temporary password will be generated for you to hand over. $firstName must change it on sign-in.';
  }

  @override
  String get platformUsersResetConfirm => 'Reset';

  @override
  String get platformUsersResetDoneTitle => 'Password reset';

  @override
  String platformUsersDeactivateTitle(String name) {
    return 'Deactivate $name?';
  }

  @override
  String platformUsersDeactivateBody(String name, String company) {
    return '$name ($company) won\'t be able to sign in from now on. Their history is kept.';
  }

  @override
  String platformUsersActivateTitle(String name) {
    return 'Activate $name?';
  }

  @override
  String platformUsersActivateBody(String name) {
    return '$name will be able to sign in again.';
  }

  @override
  String platformUsersDeactivated(String name) {
    return '$name was deactivated.';
  }

  @override
  String platformUsersActivated(String name) {
    return '$name was activated.';
  }

  @override
  String platformUsersRevokeTitle(String name) {
    return 'Sign $name out everywhere?';
  }

  @override
  String platformUsersRevokeBody(String name) {
    return '$name will be signed out immediately on every device and must sign in again.';
  }

  @override
  String get platformUsersRevokeConfirm => 'Revoke sessions';

  @override
  String platformUsersRevoked(String name) {
    return '$name was signed out everywhere.';
  }

  @override
  String get platformUsersActionError =>
      'We couldn\'t complete the action. Try again.';

  @override
  String get sideMenuShortUsers => 'Users';

  @override
  String commonLicenseExpiresIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Expires in $days days',
      one: 'Expires in 1 day',
      zero: 'Expires today',
    );
    return '$_temp0';
  }

  @override
  String commonLicensePillLabeled(String status) {
    return 'License: $status';
  }

  @override
  String get licensesTitle => 'Licenses';

  @override
  String get licensesSubtitle =>
      'Sorted by expiration. Those expiring in 30 days or less are highlighted.';

  @override
  String get licensesColumnCompany => 'Company';

  @override
  String get licensesColumnPlan => 'Type';

  @override
  String get licensesColumnStatus => 'Status';

  @override
  String get licensesColumnStart => 'Start';

  @override
  String get licensesColumnEnd => 'Expires';

  @override
  String get licensesColumnRemaining => 'Remaining';

  @override
  String get licensesColumnUsers => 'Users';

  @override
  String get licensesColumnLocations => 'Locations';

  @override
  String get licensesColumnActions => 'Actions';

  @override
  String licensesDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
      zero: 'Expires today',
    );
    return '$_temp0';
  }

  @override
  String licensesExpiredAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Expired $days days ago',
      one: 'Expired 1 day ago',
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
      other: '$users users',
      one: '1 user',
    );
    String _temp1 = intl.Intl.pluralLogic(
      locations,
      locale: localeName,
      other: '$locations locations',
      one: '1 location',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String licensesPeriod(String start, String end) {
    return '$start – $end';
  }

  @override
  String get licensesActionRenew => 'Renew';

  @override
  String get licensesActionEdit => 'Edit';

  @override
  String licensesRenewTitle(String name) {
    return 'Renew $name\'s license?';
  }

  @override
  String licensesRenewBody(String plan, String date) {
    return 'One year is added: the $plan license will stay active until $date.';
  }

  @override
  String get licensesRenewConfirm => 'Renew 12 months';

  @override
  String licensesRenewed(String name, String date) {
    return '$name\'s license renewed until $date.';
  }

  @override
  String get licensesActionError =>
      'We couldn\'t renew the license. Try again.';

  @override
  String get licensesEmpty => 'No licenses yet.';

  @override
  String get licensesLoadError =>
      'We couldn\'t load the licenses. Check your connection and try again.';

  @override
  String get licensesCardPeriod => 'Period';

  @override
  String get licensesCardLimits => 'Limits';

  @override
  String get platformActivityTitle => 'Activity';

  @override
  String get platformActivitySubtitle => 'Audit log of the admin panel.';

  @override
  String get platformActivityFilterLabel => 'Filter by action';

  @override
  String get platformActivityFilterAll => 'All actions';

  @override
  String get platformActivityColumnAction => 'Action';

  @override
  String get platformActivityColumnDetail => 'Detail';

  @override
  String get platformActivityColumnActor => 'Actor';

  @override
  String get platformActivityColumnDate => 'Date and time';

  @override
  String get platformActivityEmpty => 'No records.';

  @override
  String get platformActivityLoadMore => 'Load more';

  @override
  String platformActivityShowing(int shown, int total) {
    return 'Showing $shown of $total';
  }

  @override
  String get platformActivityLoadError =>
      'We couldn\'t load the activity. Check your connection and try again.';

  @override
  String get auditActionSettingsUpdated => 'Settings updated';

  @override
  String get commonDiscard => 'Discard';

  @override
  String get commonSave => 'Save';

  @override
  String get platformSettingsTitle => 'Platform settings';

  @override
  String get platformSettingsSubtitle => 'Applies to every company.';

  @override
  String get platformSettingsSupportSection => 'Support';

  @override
  String get platformSettingsSupportHint =>
      'They appear in the sign-in block messages (expired license, suspended company, deactivated user).';

  @override
  String get platformSettingsSupportEmail => 'Support email';

  @override
  String get platformSettingsSupportEmailHint => 'support@sinpeverify.cr';

  @override
  String get platformSettingsSupportPhone => 'Support phone';

  @override
  String get platformSettingsSupportPhoneHint => '4000-1234';

  @override
  String get platformSettingsLicensesSection => 'Licenses';

  @override
  String get platformSettingsWarningDays =>
      'Warn about expirations (days before)';

  @override
  String get platformSettingsAutoBlock =>
      'Block access when the license expires';

  @override
  String get platformSettingsAutoBlockDesc =>
      'Users see the expired license notice when signing in.';

  @override
  String get platformSettingsNotifyAdmins =>
      'Notify merchant administrators before expiration';

  @override
  String get platformSettingsNotifyAdminsDesc =>
      'Sent according to the configured days.';

  @override
  String get platformSettingsSecuritySection => 'Security';

  @override
  String get platformSettingsTwoFactor =>
      'Require two-step verification for Super Admins';

  @override
  String get platformSettingsTwoFactorDesc =>
      'Recommended for SINPE VERIFY team accounts.';

  @override
  String platformSettingsLastUpdate(String who, String when) {
    return 'Last updated: $who · $when';
  }

  @override
  String get platformSettingsErrorRequired => 'This field is required.';

  @override
  String get platformSettingsErrorEmail => 'That email doesn\'t look valid.';

  @override
  String get platformSettingsErrorPhone => 'The phone must have 8 digits.';

  @override
  String get platformSettingsErrorDays => 'Enter a number between 1 and 90.';

  @override
  String get platformSettingsSaved => 'Settings saved.';

  @override
  String get platformSettingsSaveError =>
      'We couldn\'t save the settings. Try again.';

  @override
  String get platformSettingsLoadError =>
      'We couldn\'t load the settings. Check your connection and try again.';

  @override
  String get platformSettingsTwoFactorOffTitle =>
      'Turn off two-step verification?';

  @override
  String get platformSettingsTwoFactorOffBody =>
      'SINPE VERIFY team accounts will be able to sign in with just their password. If one leaks, whoever has it gets into the panel for every company.';

  @override
  String get platformSettingsAutoBlockOffTitle =>
      'Stop blocking access on expiration?';

  @override
  String get platformSettingsAutoBlockOffBody =>
      'Companies with an expired license will keep signing in and using the platform until you suspend them manually.';

  @override
  String get platformSettingsConfirmSave => 'Save anyway';
}
