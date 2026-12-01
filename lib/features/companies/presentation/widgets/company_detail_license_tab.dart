import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/entities/license.dart';
import 'package:sinpe_verify_admin_web/core/utils/formatters.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_detail_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/company_create_form.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/labels/app_labels.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/buttons/app_secondary_button.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/inputs/app_date_field.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/inputs/app_option_card.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/inputs/app_text_field.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_responsive_grid.dart';

/// Pestaña Licencia: cambiar tipo, vencimiento y límites; renovar 12 meses;
/// cancelar (pide confirmación). La página vuelve a crear este widget
/// (con otra `key`) cuando se recargan los datos.
class CompanyDetailLicenseTab extends StatefulWidget {
  const CompanyDetailLicenseTab({
    super.key,
    required this.detail,
    required this.isBusy,
    required this.onSave,
    required this.onRenew,
    required this.onCancel,
  });

  final CompanyDetailEntity detail;
  final bool isBusy;
  final ValueChanged<CompanyLicenseUpdate> onSave;
  final VoidCallback onRenew;
  final VoidCallback onCancel;

  @override
  State<CompanyDetailLicenseTab> createState() =>
      _CompanyDetailLicenseTabState();
}

class _CompanyDetailLicenseTabState extends State<CompanyDetailLicenseTab> {
  final _formKey = GlobalKey<FormState>();
  late LicensePlan _plan;
  late DateTime _endsAt;
  late final TextEditingController _maxUsers;
  late final TextEditingController _maxLocations;
  bool _attempted = false;

  CompanyDetailEntity get _detail => widget.detail;

  @override
  void initState() {
    super.initState();
    final company = _detail.company;
    final crEnd = AppFormatters.toCostaRica(company.licenseEndsAt);
    _plan = company.licensePlan;
    _endsAt = DateTime(crEnd.year, crEnd.month, crEnd.day);
    _maxUsers = TextEditingController(text: '${_detail.maxUsers}')
      ..addListener(_refresh);
    _maxLocations = TextEditingController(text: '${_detail.maxLocations}')
      ..addListener(_refresh);
  }

  @override
  void dispose() {
    _maxUsers.dispose();
    _maxLocations.dispose();
    super.dispose();
  }

  void _refresh() => setState(() {});

  /// Fin del día en Costa Rica (23:59, UTC-6) para la fecha elegida.
  DateTime get _endsAtUtc => DateTime.utc(
    _endsAt.year,
    _endsAt.month,
    _endsAt.day,
    23,
    59,
  ).add(const Duration(hours: 6));

  bool get _isDirty {
    final company = _detail.company;
    final crEnd = AppFormatters.toCostaRica(company.licenseEndsAt);
    return _plan != company.licensePlan ||
        DateTime(crEnd.year, crEnd.month, crEnd.day) != _endsAt ||
        _maxUsers.text != '${_detail.maxUsers}' ||
        _maxLocations.text != '${_detail.maxLocations}';
  }

  CompanyLicenseUpdate? _currentUpdate() {
    final users = int.tryParse(_maxUsers.text);
    final locations = int.tryParse(_maxLocations.text);
    if (users == null || locations == null) return null;
    return CompanyLicenseUpdate(
      plan: _plan,
      endsAt: _endsAtUtc,
      maxUsers: users,
      maxLocations: locations,
    );
  }

  CompanyLicenseUpdateError? get _ruleError {
    final update = _currentUpdate();
    return update == null ? null : _detail.validateLicenseUpdate(update);
  }

  void _save() {
    setState(() => _attempted = true);
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final update = _currentUpdate();
    if (update == null || _ruleError != null) return;
    widget.onSave(update);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final v = CompanyCreateValidators(l10n);
    final company = _detail.company;
    final ruleError = _ruleError;
    final busy = widget.isBusy;

    String? usersError(String? value) =>
        v.positiveInt(value) ??
        (ruleError == CompanyLicenseUpdateError.usersBelowActive
            ? l10n.companyDetailLicenseErrorUsersBelow(_detail.activeUsersCount)
            : null);
    String? locationsError(String? value) =>
        v.positiveInt(value) ??
        (ruleError == CompanyLicenseUpdateError.locationsBelowCurrent
            ? l10n.companyDetailLicenseErrorLocationsBelow(
                _detail.locations.length,
              )
            : null);

    final now = DateTime.now();

    return AppCard(
      padding: EdgeInsets.all(context.isMobile ? 16 : 24),
      child: Form(
        key: _formKey,
        autovalidateMode: _attempted
            ? AutovalidateMode.onUserInteraction
            : AutovalidateMode.disabled,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 4,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    l10n.companyDetailLicenseTitle,
                    style: AppText.h2,
                  ),
                ),
                Text(
                  l10n.companyDetailLicensePeriod(
                    AppFormatters.mediumDate(_detail.licenseStartsAt, locale),
                    AppFormatters.mediumDate(company.licenseEndsAt, locale),
                  ),
                  style: AppText.body2.copyWith(
                    fontSize: 13,
                    color: AppTheme.textSubtle,
                  ),
                ),
              ],
            ),
            AppResponsiveGrid(
              minItemWidth: 170,
              spacing: 10,
              children: [
                for (final plan in LicensePlan.values)
                  AppOptionCard(
                    title: AppLabels.licensePlan(l10n, plan),
                    description: l10n.companyCreatePlanLimits(
                      plan.defaultMaxUsers,
                      plan.defaultMaxLocations,
                    ),
                    selected: _plan == plan,
                    onTap: () => setState(() {
                      _plan = plan;
                      _maxUsers.text = '${plan.defaultMaxUsers}';
                      _maxLocations.text = '${plan.defaultMaxLocations}';
                    }),
                  ),
              ],
            ),
            AppResponsiveGrid(
              minItemWidth: 170,
              equalHeight: false,
              children: [
                AppDateField(
                  label: l10n.companyCreateEnd,
                  value: _endsAt,
                  firstDate: DateTime(now.year - 2),
                  lastDate: DateTime(now.year + 10),
                  validator: (_) =>
                      ruleError == CompanyLicenseUpdateError.endBeforeStart
                      ? l10n.companyDetailLicenseErrorEnd
                      : null,
                  onChanged: (date) => setState(() => _endsAt = date),
                ),
                AppTextField(
                  label: l10n.companyCreateMaxUsers,
                  controller: _maxUsers,
                  numeric: true,
                  maxLength: 3,
                  inputFormatters: CompanyCreateFormatters.digits,
                  keyboardType: TextInputType.number,
                  validator: usersError,
                  onSubmitted: (_) => _save(),
                ),
                AppTextField(
                  label: l10n.companyCreateMaxLocations,
                  controller: _maxLocations,
                  numeric: true,
                  maxLength: 3,
                  inputFormatters: CompanyCreateFormatters.digits,
                  keyboardType: TextInputType.number,
                  validator: locationsError,
                  onSubmitted: (_) => _save(),
                ),
              ],
            ),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 8,
              runSpacing: 8,
              children: [
                if (company.licenseStatus != LicenseStatus.cancelled)
                  AppSecondaryButton(
                    label: l10n.companyDetailLicenseCancel,
                    destructive: true,
                    onPressed: busy ? null : widget.onCancel,
                  )
                else
                  const SizedBox.shrink(),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    AppSecondaryButton(
                      label: l10n.companyDetailLicenseRenew,
                      onPressed: busy ? null : widget.onRenew,
                    ),
                    FilledButton(
                      onPressed: busy || !_isDirty ? null : _save,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 44),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                      ),
                      child: Text(l10n.commonSaveChanges),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
