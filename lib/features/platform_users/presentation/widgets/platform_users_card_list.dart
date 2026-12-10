import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/entities/platform_user_entity.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/presentation/widgets/platform_users_actions.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/presentation/widgets/platform_users_cells.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_responsive_grid.dart';

/// Usuarios como tarjetas (móvil, tablet y pantallas medianas).
class PlatformUsersCardList extends StatelessWidget {
  const PlatformUsersCardList({
    super.key,
    required this.users,
    required this.now,
    required this.handlers,
    required this.busyIds,
  });

  final List<PlatformUserEntity> users;
  final DateTime now;
  final PlatformUserActionHandlers handlers;
  final Set<String> busyIds;

  @override
  Widget build(BuildContext context) {
    return AppResponsiveGrid(
      minItemWidth: 340,
      spacing: context.isMobile ? 12 : 16,
      children: [
        for (final user in users)
          _UserCard(
            user: user,
            now: now,
            handlers: handlers,
            isBusy: busyIds.contains(user.id),
          ),
      ],
    );
  }
}

class _UserCard extends StatelessWidget {
  const _UserCard({
    required this.user,
    required this.now,
    required this.handlers,
    required this.isBusy,
  });

  final PlatformUserEntity user;
  final DateTime now;
  final PlatformUserActionHandlers handlers;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final value = AppText.body2.copyWith(color: AppTheme.text);

    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Row(
            spacing: 12,
            children: [
              Expanded(child: PlatformUserIdentity(user: user)),
              PlatformUserStatusPill(isActive: user.isActive),
            ],
          ),
          const Divider(height: 1),
          _InfoRow(
            label: l10n.platformUsersColumnUsername,
            child: Text(user.username, style: value),
          ),
          _InfoRow(
            label: l10n.platformUsersColumnCompany,
            child: PlatformUserCompanyLink(
              name: user.companyName,
              onTap: () => handlers.onOpenCompany(user),
            ),
          ),
          _InfoRow(
            label: l10n.platformUsersColumnLastAccess,
            child: Text(
              platformUserLastAccess(l10n, user, now, locale),
              style: value,
            ),
          ),
          const SizedBox(height: 2),
          PlatformUserActions(user: user, handlers: handlers, isBusy: isBusy),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        SizedBox(
          width: 110,
          child: Text(
            label,
            style: AppText.body2.copyWith(
              fontSize: 13,
              color: AppTheme.textSubtle,
            ),
          ),
        ),
        Expanded(child: child),
      ],
    );
  }
}
