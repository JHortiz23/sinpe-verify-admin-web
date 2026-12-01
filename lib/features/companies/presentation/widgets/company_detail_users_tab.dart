import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/features/companies/domain/entities/company_detail_entity.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/labels/app_labels.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/buttons/app_secondary_button.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_avatar.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_status_pill.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_empty_state.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';

/// Pestaña Usuarios: administradores y empleados del comercio, con
/// "Restablecer clave" y "Desactivar" / "Activar".
class CompanyDetailUsersTab extends StatelessWidget {
  const CompanyDetailUsersTab({
    super.key,
    required this.users,
    required this.now,
    required this.busyUserIds,
    required this.onResetPassword,
    required this.onToggleActive,
  });

  final List<CompanyUserEntity> users;
  final DateTime now;
  final Set<String> busyUserIds;
  final ValueChanged<CompanyUserEntity> onResetPassword;
  final ValueChanged<CompanyUserEntity> onToggleActive;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    if (users.isEmpty) {
      return AppCard(
        child: AppEmptyState(message: l10n.companyDetailUsersEmpty),
      );
    }

    // Administradores primero; luego por nombre.
    final sorted = [...users]
      ..sort((a, b) {
        if (a.role != b.role) return a.role == UserRole.admin ? -1 : 1;
        return a.fullName.compareTo(b.fullName);
      });

    return AppCard(
      child: Column(
        children: [
          for (var i = 0; i < sorted.length; i++) ...[
            if (i > 0) const Divider(height: 1),
            _UserRow(
              user: sorted[i],
              now: now,
              isBusy: busyUserIds.contains(sorted[i].id),
              onResetPassword: () => onResetPassword(sorted[i]),
              onToggleActive: () => onToggleActive(sorted[i]),
            ),
          ],
        ],
      ),
    );
  }
}

class _UserRow extends StatelessWidget {
  const _UserRow({
    required this.user,
    required this.now,
    required this.isBusy,
    required this.onResetPassword,
    required this.onToggleActive,
  });

  final CompanyUserEntity user;
  final DateTime now;
  final bool isBusy;
  final VoidCallback onResetPassword;
  final VoidCallback onToggleActive;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final role = user.role == UserRole.admin
        ? l10n.commonRoleAdmin
        : l10n.commonRoleEmployee;
    final access = user.mustChangePassword
        ? l10n.companyDetailUserPending
        : user.lastAccessAt == null
        ? l10n.companyDetailUserNeverAccessed
        : l10n.companyDetailUserLastAccess(
            AppLabels.relativeTimeInline(l10n, user.lastAccessAt!, now, locale),
          );

    final info = Row(
      spacing: 12,
      children: [
        AppAvatar(initials: user.initials, size: 32),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              Text(
                user.fullName,
                style: AppText.body2.copyWith(fontWeight: FontWeight.w600),
              ),
              Text(
                '$role · ${user.username} · $access',
                style: AppText.body2.copyWith(
                  fontSize: 13,
                  color: AppTheme.textSubtle,
                ),
              ),
            ],
          ),
        ),
      ],
    );

    final trailing = Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        AppStatusPill(
          label: user.isActive
              ? l10n.commonUserActive
              : l10n.commonUserInactive,
          tone: user.isActive ? AppStatusTone.success : AppStatusTone.neutral,
        ),
        AppSecondaryButton(
          label: l10n.companyDetailResetPassword,
          small: true,
          onPressed: isBusy ? null : onResetPassword,
        ),
        AppSecondaryButton(
          label: user.isActive
              ? l10n.companyDetailDeactivate
              : l10n.companyDetailActivate,
          small: true,
          destructive: user.isActive,
          onPressed: isBusy ? null : onToggleActive,
        ),
      ],
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Angosto: estado y botones debajo del nombre.
          if (constraints.maxWidth < 640) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                info,
                Padding(
                  padding: const EdgeInsets.only(left: 44),
                  child: trailing,
                ),
              ],
            );
          }
          return Row(
            spacing: 12,
            children: [
              Expanded(child: info),
              trailing,
            ],
          );
        },
      ),
    );
  }
}
