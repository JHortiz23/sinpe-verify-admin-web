import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/features/admin_dashboard/presentation/widgets/admin_dashboard_stats.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_responsive_grid.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/loading/app_skeleton_box.dart';

/// Esqueletos de carga con la forma real de cada sección del dashboard.
abstract final class AdminDashboardSkeleton {
  /// Tarjetas de métricas.
  static Widget stats(BuildContext context) => AppResponsiveGrid(
    minItemWidth: AdminDashboardStats.minCardWidth(context),
    spacing: AdminDashboardStats.spacing(context),
    children: List.generate(6, (_) => const _StatSkeleton()),
  );

  /// "Requieren seguimiento": encabezado y filas.
  static Widget followUps() => const AppCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: AppSkeletonBox(width: 200, height: 20),
        ),
        Divider(height: 1),
        _RowSkeleton(withButton: true),
        Divider(height: 1),
        _RowSkeleton(withButton: true),
        Divider(height: 1),
        _RowSkeleton(withButton: true),
      ],
    ),
  );

  /// "Actividad reciente": encabezado y renglones.
  static Widget recentActivity() => const AppCard(
    padding: EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 16,
      children: [
        AppSkeletonBox(width: 170, height: 20),
        _LineSkeleton(),
        _LineSkeleton(),
        _LineSkeleton(),
        _LineSkeleton(),
      ],
    ),
  );
}

class _StatSkeleton extends StatelessWidget {
  const _StatSkeleton();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        border: Border.all(color: AppTheme.border),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          FractionallySizedBox(
            widthFactor: 0.8,
            child: AppSkeletonBox(height: 12),
          ),
          AppSkeletonBox(width: 48, height: 26),
          FractionallySizedBox(
            widthFactor: 0.6,
            child: AppSkeletonBox(height: 12),
          ),
        ],
      ),
    );
  }
}

class _RowSkeleton extends StatelessWidget {
  const _RowSkeleton({required this.withButton});

  final bool withButton;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        spacing: 12,
        children: [
          const AppSkeletonBox(width: 8, height: 8, radius: 4),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 6,
              children: [
                FractionallySizedBox(
                  widthFactor: 0.4,
                  child: AppSkeletonBox(height: 14),
                ),
                FractionallySizedBox(
                  widthFactor: 0.7,
                  child: AppSkeletonBox(height: 12),
                ),
              ],
            ),
          ),
          if (withButton) const AppSkeletonBox(width: 110, height: 36),
        ],
      ),
    );
  }
}

class _LineSkeleton extends StatelessWidget {
  const _LineSkeleton();

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 3),
          child: AppSkeletonBox(width: 8, height: 8, radius: 4),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 6,
            children: [
              FractionallySizedBox(
                widthFactor: 0.75,
                child: AppSkeletonBox(height: 13),
              ),
              FractionallySizedBox(
                widthFactor: 0.4,
                child: AppSkeletonBox(height: 11),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
