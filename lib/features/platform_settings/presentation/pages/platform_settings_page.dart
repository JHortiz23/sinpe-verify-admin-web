import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/injector.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/features/platform_settings/domain/entities/platform_settings_entity.dart';
import 'package:sinpe_verify_admin_web/features/platform_settings/presentation/widgets/platform_settings_form.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/labels/app_labels.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_confirm_dialog.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_load_error.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_toast.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/loading/app_skeleton_box.dart';

/// Configuración de la plataforma (`/admin/settings`): soporte, avisos y
/// bloqueo por vencimiento, y verificación en dos pasos del Super Admin.
///
/// Apagar el bloqueo al vencer o la verificación en dos pasos pide
/// confirmación con la consecuencia. Guardar queda en la auditoría.
class PlatformSettingsPage extends StatefulWidget {
  const PlatformSettingsPage({super.key});

  @override
  State<PlatformSettingsPage> createState() => _PlatformSettingsPageState();
}

class _PlatformSettingsPageState extends State<PlatformSettingsPage> {
  /// Ancho máximo del formulario (como el prototipo).
  static const double _maxWidth = 760;

  PlatformSettingsSnapshot? _snapshot;
  bool _hasError = false;
  bool _isSaving = false;

  /// Cambia al guardar para que el formulario tome los valores nuevos.
  int _version = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _hasError = false);
    try {
      final snapshot = await Injector.getPlatformSettingsUseCase();
      if (!mounted) return;
      setState(() => _snapshot = snapshot);
    } catch (_) {
      if (mounted) setState(() => _hasError = true);
    }
  }

  Future<void> _save(PlatformSettingsEntity next) async {
    final l10n = AppLocalizations.of(context);
    final current = _snapshot!.settings;

    // Cambios que bajan la protección: se confirman uno por uno.
    final risky = [
      if (current.turnsOffTwoFactor(next))
        (
          l10n.platformSettingsTwoFactorOffTitle,
          l10n.platformSettingsTwoFactorOffBody,
        ),
      if (current.turnsOffAutoBlock(next))
        (
          l10n.platformSettingsAutoBlockOffTitle,
          l10n.platformSettingsAutoBlockOffBody,
        ),
    ];
    for (final (title, body) in risky) {
      final ok = await AppConfirmDialog.show(
        context,
        title: title,
        body: body,
        confirmLabel: l10n.platformSettingsConfirmSave,
        cancelLabel: l10n.commonCancel,
        destructive: true,
        icon: LucideIcons.shieldAlert,
      );
      if (!ok || !mounted) return;
    }

    setState(() => _isSaving = true);
    try {
      final saved = await Injector.savePlatformSettingsUseCase(next);
      if (!mounted) return;
      setState(() {
        _snapshot = saved;
        _version++;
      });
      AppToast.show(context, l10n.platformSettingsSaved);
    } catch (_) {
      if (mounted) {
        AppToast.show(
          context,
          l10n.platformSettingsSaveError,
          kind: AppToastKind.error,
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final isMobile = context.isMobile;
    final snapshot = _snapshot;

    final Widget content;
    if (_hasError && snapshot == null) {
      content = AppLoadError(
        message: l10n.platformSettingsLoadError,
        retryLabel: l10n.commonRetry,
        onRetry: _load,
      );
    } else if (snapshot == null) {
      content = const _SettingsSkeleton();
    } else {
      final updatedAt = snapshot.updatedAt;
      content = PlatformSettingsForm(
        key: ValueKey(_version),
        initial: snapshot.settings,
        isSaving: _isSaving,
        onSave: _save,
        footer: updatedAt == null || snapshot.updatedBy == null
            ? null
            : l10n.platformSettingsLastUpdate(
                snapshot.updatedBy!,
                AppLabels.dateTime(l10n, updatedAt, DateTime.now(), locale),
              ),
      );
    }

    return SingleChildScrollView(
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
                  l10n.platformSettingsTitle,
                  style: AppText.h1.copyWith(fontSize: isMobile ? 22 : 28),
                ),
              ),
              Text(
                l10n.platformSettingsSubtitle,
                style: AppText.body2.copyWith(color: AppTheme.textSubtle),
              ),
            ],
          ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _maxWidth),
              child: content,
            ),
          ),
        ],
      ),
    );
  }
}

/// Esqueleto con la forma del formulario.
class _SettingsSkeleton extends StatelessWidget {
  const _SettingsSkeleton();

  @override
  Widget build(BuildContext context) {
    return const AppCard(
      padding: EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 14,
        children: [
          AppSkeletonBox(width: 90, height: 16),
          AppSkeletonBox(height: 44),
          AppSkeletonBox(height: 44),
          SizedBox(height: 4),
          AppSkeletonBox(width: 90, height: 16),
          AppSkeletonBox(width: 260, height: 44),
          AppSkeletonBox(height: 32),
          AppSkeletonBox(height: 32),
        ],
      ),
    );
  }
}
