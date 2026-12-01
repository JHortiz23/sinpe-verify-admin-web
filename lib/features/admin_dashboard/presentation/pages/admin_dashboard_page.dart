import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/injector.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/domain/entities/admin_dashboard_entity.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/presentation/widgets/admin_dashboard_follow_ups.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/presentation/widgets/admin_dashboard_header.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/presentation/widgets/admin_dashboard_recent_activity.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/presentation/widgets/admin_dashboard_skeleton.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/presentation/widgets/admin_dashboard_stats.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/feedback/app_load_error.dart';

/// Inicio del Super Admin: métricas de la plataforma, compañías que
/// requieren seguimiento y actividad reciente.
///
/// Layout:
/// - Contenido ancho (≥ [_twoColumnMinWidth]): seguimiento y actividad lado a lado.
/// - Más angosto (tablet vertical, móvil): una sección debajo de la otra.
class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage> {
  /// 420 (seguimiento) + 16 + 340 (actividad), como en el prototipo.
  static const double _twoColumnMinWidth = 776;

  AdminDashboardEntity? _dashboard;
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });
    try {
      final dashboard = await Injector.getAdminDashboardUseCase();
      if (!mounted) return;
      setState(() {
        _dashboard = dashboard;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isMobile = context.isMobile;
    final gap = isMobile ? 16.0 : 20.0;
    final now = DateTime.now();
    final dashboard = _dashboard;

    final List<Widget> sections;
    if (_isLoading) {
      sections = [
        AdminDashboardSkeleton.stats(context),
        _Panels(
          left: AdminDashboardSkeleton.followUps(),
          right: AdminDashboardSkeleton.recentActivity(),
          minWidthForRow: _twoColumnMinWidth,
          gap: 16,
        ),
      ];
    } else if (_hasError || dashboard == null) {
      sections = [
        AppLoadError(
          message: l10n.adminDashboardLoadError,
          retryLabel: l10n.commonRetry,
          onRetry: _load,
        ),
      ];
    } else {
      sections = [
        AdminDashboardStats(stats: dashboard.stats),
        _Panels(
          left: AdminDashboardFollowUps(items: dashboard.followUps),
          right: AdminDashboardRecentActivity(
            items: dashboard.recentActivity,
            now: now,
          ),
          minWidthForRow: _twoColumnMinWidth,
          gap: 16,
        ),
      ];
    }

    return SingleChildScrollView(
      padding: isMobile
          ? const EdgeInsets.fromLTRB(14, 16, 14, 24)
          : const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: gap,
        children: [
          AdminDashboardHeader(today: now),
          ...sections,
        ],
      ),
    );
  }
}

/// Dos secciones lado a lado si hay espacio; si no, una debajo de la otra.
class _Panels extends StatelessWidget {
  const _Panels({
    required this.left,
    required this.right,
    required this.minWidthForRow,
    required this.gap,
  });

  final Widget left;
  final Widget right;
  final double minWidthForRow;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < minWidthForRow) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: gap,
            children: [left, right],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: gap,
          children: [
            Expanded(flex: 8, child: left),
            Expanded(flex: 7, child: right),
          ],
        );
      },
    );
  }
}
