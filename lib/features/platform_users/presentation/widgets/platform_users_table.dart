import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/entities/platform_user_entity.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/presentation/widgets/platform_users_actions.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/presentation/widgets/platform_users_cells.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';

/// Tabla de usuarios para pantallas anchas. Con [compactActions] la
/// columna de acciones muestra "Editar" + "⋯".
class PlatformUsersTable extends StatelessWidget {
  const PlatformUsersTable({
    super.key,
    required this.users,
    required this.now,
    required this.handlers,
    required this.busyIds,
    this.compactActions = false,
  });

  final List<PlatformUserEntity> users;
  final DateTime now;
  final PlatformUserActionHandlers handlers;
  final Set<String> busyIds;
  final bool compactActions;

  /// Ancho mínimo del contenido para cada variante; por debajo, tarjetas.
  static const double minWidthCompact = 940;
  static const double minWidthFull = 1340;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final columns = _Columns(compactActions: compactActions);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            constraints: const BoxConstraints(minHeight: 40),
            color: AppTheme.bg,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: columns.row([
              for (final label in [
                l10n.platformUsersColumnName,
                l10n.platformUsersColumnUsername,
                l10n.platformUsersColumnCompany,
                l10n.platformUsersColumnStatus,
                l10n.platformUsersColumnLastAccess,
                l10n.platformUsersColumnActions,
              ])
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.caption.copyWith(
                    color: AppTheme.textSubtle,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ]),
          ),
          for (final user in users) ...[
            const Divider(height: 1),
            _UserRow(
              user: user,
              now: now,
              columns: columns,
              handlers: handlers,
              isBusy: busyIds.contains(user.id),
            ),
          ],
        ],
      ),
    );
  }
}

/// Nombre y compañía se reparten el espacio libre; el resto es fijo.
class _Columns {
  const _Columns({required this.compactActions});

  final bool compactActions;

  Widget row(List<Widget> cells) {
    final widths = <double?>[
      null, // Nombre (flex 3)
      120, // Usuario
      null, // Compañía (flex 2)
      100, // Estado
      150, // Último acceso
      compactActions ? 130 : 520, // Acciones
    ];
    const flexes = {0: 3, 2: 2};
    return Row(
      spacing: 12,
      children: [
        for (var i = 0; i < cells.length; i++)
          if (widths[i] == null)
            Expanded(flex: flexes[i]!, child: cells[i])
          else
            SizedBox(width: widths[i], child: cells[i]),
      ],
    );
  }
}

class _UserRow extends StatefulWidget {
  const _UserRow({
    required this.user,
    required this.now,
    required this.columns,
    required this.handlers,
    required this.isBusy,
  });

  final PlatformUserEntity user;
  final DateTime now;
  final _Columns columns;
  final PlatformUserActionHandlers handlers;
  final bool isBusy;

  @override
  State<_UserRow> createState() => _UserRowState();
}

class _UserRowState extends State<_UserRow> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final user = widget.user;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        color: _hovered ? AppTheme.rowHover : AppTheme.surface,
        constraints: const BoxConstraints(minHeight: 56),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: widget.columns.row([
          PlatformUserIdentity(user: user),
          Text(
            user.username,
            overflow: TextOverflow.ellipsis,
            style: AppText.body2.copyWith(
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          PlatformUserCompanyLink(
            name: user.companyName,
            onTap: () => widget.handlers.onOpenCompany(user),
          ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: PlatformUserStatusPill(isActive: user.isActive),
          ),
          Text(
            platformUserLastAccess(l10n, user, widget.now, locale),
            style: AppText.body2.copyWith(
              fontSize: 13,
              color: AppTheme.textSubtle,
            ),
          ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: PlatformUserActions(
              user: user,
              handlers: widget.handlers,
              compact: widget.columns.compactActions,
              isBusy: widget.isBusy,
            ),
          ),
        ]),
      ),
    );
  }
}
