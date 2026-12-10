import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/core/entities/platform_activity_entity.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/display/app_audit_log_list.dart';

/// Pestaña Actividad: auditoría de plataforma de esta compañía (quién hizo
/// qué y cuándo), la más reciente primero.
class CompanyDetailActivityTab extends StatelessWidget {
  const CompanyDetailActivityTab({
    super.key,
    required this.activity,
    required this.now,
  });

  final List<PlatformActivityEntity> activity;
  final DateTime now;

  @override
  Widget build(BuildContext context) => AppAuditLogList(
    items: activity,
    now: now,
    emptyMessage: AppLocalizations.of(context).companyDetailActivityEmpty,
  );
}
