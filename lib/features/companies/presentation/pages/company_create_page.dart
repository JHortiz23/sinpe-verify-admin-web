import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:sinpe_verify_admin_web/application/injector.dart';
import 'package:sinpe_verify_admin_web/application/routes/route_names.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/created_company_entity.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/errors/companies_failure.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/company_create_admin_step.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/company_create_business_step.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/company_create_done.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/company_create_form.dart';
import 'package:sinpe_verify_admin_web/features/companies/presentation/widgets/company_create_license_step.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/buttons/app_secondary_button.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_inline_alert.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_toast.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/navigation/app_step_indicator.dart';

/// Asistente "Crear compañía" (`/admin/companies/new`), SPEC flujo G:
/// 1. Datos del negocio → 2. Licencia → 3. Administrador inicial →
/// pantalla final con las credenciales temporales.
///
/// Cada paso se valida antes de avanzar. Si el servidor rechaza un dato
/// repetido (nombre, cédula, usuario), vuelve al paso de ese dato y lo explica.
class CompanyCreatePage extends StatefulWidget {
  const CompanyCreatePage({super.key});

  @override
  State<CompanyCreatePage> createState() => _CompanyCreatePageState();
}

class _CompanyCreatePageState extends State<CompanyCreatePage> {
  static const int _lastStep = 2;

  /// Ancho máximo del formulario y de la pantalla final (como el prototipo).
  static const double _formMaxWidth = 820;
  static const double _doneMaxWidth = 640;

  late CompanyCreateForm _form = CompanyCreateForm();
  final _formKeys = List.generate(3, (_) => GlobalKey<FormState>());
  final _scrollController = ScrollController();

  int _step = 0;
  bool _isSubmitting = false;
  String? _error;
  CreatedCompanyEntity? _created;

  /// Después del primer intento de avanzar, los errores se actualizan al escribir.
  final Set<int> _attempted = {};

  @override
  void dispose() {
    _form.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _goToStep(int step, {String? error}) {
    setState(() {
      _step = step;
      _error = error;
    });
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    }
  }

  void _back() {
    if (_step > 0 && !_isSubmitting) _goToStep(_step - 1);
  }

  Future<void> _next() async {
    if (_isSubmitting) return;
    setState(() => _attempted.add(_step));
    if (!(_formKeys[_step].currentState?.validate() ?? false)) return;

    if (_step < _lastStep) {
      _goToStep(_step + 1);
      return;
    }
    await _submit();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    setState(() {
      _isSubmitting = true;
      _error = null;
    });
    try {
      final created = await Injector.createCompanyUseCase(_form.toEntity());
      if (!mounted) return;
      setState(() {
        _created = created;
        _isSubmitting = false;
      });
      AppToast.show(context, l10n.companyCreateDoneTitle(created.companyName));
    } on CompaniesFailure catch (failure) {
      if (!mounted) return;
      setState(() => _isSubmitting = false);
      switch (failure) {
        case CompanyNameTakenFailure():
          _goToStep(0, error: l10n.companyCreateErrorNameTaken);
        case CompanyLegalIdTakenFailure():
          _goToStep(0, error: l10n.companyCreateErrorLegalIdTaken);
        case UsernameTakenFailure():
          setState(() => _error = l10n.companyCreateErrorUsernameTaken);
        default:
          setState(() => _error = l10n.companyCreateErrorGeneric);
      }
    }
  }

  Future<void> _copyCredentials() async {
    final created = _created;
    if (created == null) return;
    final l10n = AppLocalizations.of(context);
    await Clipboard.setData(
      ClipboardData(
        text: l10n.companyCreateCredentialsText(
          created.adminUsername,
          created.temporaryPassword,
        ),
      ),
    );
    if (mounted) AppToast.show(context, l10n.companyCreateDoneCopied);
  }

  void _createAnother() {
    final old = _form;
    setState(() {
      _form = CompanyCreateForm();
      _created = null;
      _step = 0;
      _error = null;
      _attempted.clear();
    });
    // Se libera después del cuadro, cuando los campos ya no lo usan.
    WidgetsBinding.instance.addPostFrameCallback((_) => old.dispose());
  }

  void _viewCompany() {
    final created = _created;
    if (created == null) return;
    context.goNamed(
      RouteNames.adminCompanyDetail,
      pathParameters: {RoutePaths.companyIdParam: created.companyId},
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isMobile = context.isMobile;
    final created = _created;

    return SingleChildScrollView(
      controller: _scrollController,
      padding: isMobile
          ? const EdgeInsets.fromLTRB(14, 16, 14, 24)
          : const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: isMobile ? 16 : 20,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              Semantics(
                header: true,
                child: Text(
                  l10n.companyCreateTitle,
                  style: AppText.h1.copyWith(fontSize: isMobile ? 22 : 28),
                ),
              ),
              Text(
                l10n.companyCreateSubtitle,
                style: AppText.body2.copyWith(color: AppTheme.textSubtle),
              ),
            ],
          ),
          if (created != null)
            _MaxWidth(
              maxWidth: _doneMaxWidth,
              child: CompanyCreateDone(
                created: created,
                onCopy: _copyCredentials,
                onCreateAnother: _createAnother,
                onViewCompany: _viewCompany,
              ),
            )
          else ...[
            AppStepIndicator(
              current: _step,
              semanticLabel: l10n.companyCreateStepProgress(
                _step + 1,
                _lastStep + 1,
              ),
              steps: [
                l10n.companyCreateStepBusiness,
                l10n.companyCreateStepLicense,
                l10n.companyCreateStepAdmin,
              ],
            ),
            _MaxWidth(
              maxWidth: _formMaxWidth,
              child: AppCard(
                padding: EdgeInsets.all(isMobile ? 16 : 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 20,
                  children: [
                    // Los tres formularios se mantienen vivos (IndexedStack)
                    // para no perder lo escrito al ir y volver.
                    IndexedStack(
                      index: _step,
                      sizing: StackFit.passthrough,
                      children: [
                        for (var i = 0; i <= _lastStep; i++)
                          Visibility(
                            visible: i == _step,
                            maintainState: true,
                            child: Form(
                              key: _formKeys[i],
                              autovalidateMode: _attempted.contains(i)
                                  ? AutovalidateMode.onUserInteraction
                                  : AutovalidateMode.disabled,
                              child: _stepContent(i),
                            ),
                          ),
                      ],
                    ),
                    if (_error != null) AppInlineAlert(message: _error!),
                    _StepNavigation(
                      isFirst: _step == 0,
                      isLast: _step == _lastStep,
                      isSubmitting: _isSubmitting,
                      onBack: _back,
                      onNext: _next,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _stepContent(int step) => switch (step) {
    0 => CompanyCreateBusinessStep(form: _form, onSubmit: _next),
    1 => CompanyCreateLicenseStep(
      form: _form,
      today: DateTime.now(),
      onChanged: () => setState(() {}),
      onSubmit: _next,
    ),
    _ => CompanyCreateAdminStep(form: _form, onSubmit: _next),
  };
}

/// Botones "Atrás" y "Siguiente" / "Crear compañía".
class _StepNavigation extends StatelessWidget {
  const _StepNavigation({
    required this.isFirst,
    required this.isLast,
    required this.isSubmitting,
    required this.onBack,
    required this.onNext,
  });

  final bool isFirst;
  final bool isLast;
  final bool isSubmitting;
  final VoidCallback onBack;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Row(
      children: [
        AppSecondaryButton(
          label: l10n.commonBack,
          onPressed: isFirst || isSubmitting ? null : onBack,
        ),
        const Spacer(),
        FilledButton(
          onPressed: isSubmitting ? null : onNext,
          style: FilledButton.styleFrom(
            minimumSize: const Size(0, 44),
            padding: const EdgeInsets.symmetric(horizontal: 20),
          ),
          child: isSubmitting
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppTheme.surface,
                  ),
                )
              : Text(isLast ? l10n.companyCreateSubmit : l10n.commonNext),
        ),
      ],
    );
  }
}

/// Alinea a la izquierda con un ancho máximo (en pantallas chicas ocupa todo).
class _MaxWidth extends StatelessWidget {
  const _MaxWidth({required this.maxWidth, required this.child});

  final double maxWidth;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
