import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/features/platform_users/domain/entities/platform_user_entity.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/labels/app_labels.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_avatar.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_status_pill.dart';

/// Piezas de un usuario que se repiten en la tabla y en las tarjetas.

/// Avatar, nombre y correo.
class PlatformUserIdentity extends StatelessWidget {
  const PlatformUserIdentity({super.key, required this.user});

  final PlatformUserEntity user;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10,
      children: [
        AppAvatar(initials: user.initials, size: 32),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                user.fullName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.body2.copyWith(fontWeight: FontWeight.w600),
              ),
              Text(
                user.email,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.caption.copyWith(color: AppTheme.textSubtle),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// "Activo" (verde) o "Inactivo" (gris).
class PlatformUserStatusPill extends StatelessWidget {
  const PlatformUserStatusPill({super.key, required this.isActive});

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppStatusPill(
      label: isActive ? l10n.commonUserActive : l10n.commonUserInactive,
      tone: isActive ? AppStatusTone.success : AppStatusTone.neutral,
    );
  }
}

/// Nombre de la compañía tocable: abre su detalle en la pestaña Usuarios.
class PlatformUserCompanyLink extends StatefulWidget {
  const PlatformUserCompanyLink({
    super.key,
    required this.name,
    required this.onTap,
  });

  final String name;
  final VoidCallback onTap;

  @override
  State<PlatformUserCompanyLink> createState() =>
      _PlatformUserCompanyLinkState();
}

class _PlatformUserCompanyLinkState extends State<PlatformUserCompanyLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: Text(
            widget.name,
            style: AppText.body2.copyWith(
              color: _hovered ? AppTheme.primary : AppTheme.text,
              decoration: _hovered ? TextDecoration.underline : null,
              decorationColor: AppTheme.primary,
            ),
          ),
        ),
      ),
    );
  }
}

/// Último acceso: "Primer ingreso pendiente", "Sin accesos" o relativo.
String platformUserLastAccess(
  AppLocalizations l10n,
  PlatformUserEntity user,
  DateTime now,
  String locale,
) {
  if (user.mustChangePassword) return l10n.platformUsersLastAccessPending;
  final last = user.lastAccessAt;
  if (last == null) return l10n.platformUsersLastAccessNever;
  return AppLabels.relativeTime(l10n, last, now, locale);
}
