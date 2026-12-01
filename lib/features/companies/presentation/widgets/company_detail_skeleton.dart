import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_responsive_grid.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/loading/app_skeleton_box.dart';

/// Esqueleto de carga del detalle: título, pestañas y tarjetas del resumen.
class CompanyDetailSkeleton extends StatelessWidget {
  const CompanyDetailSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 20,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            AppSkeletonBox(width: 280, height: 28),
            AppSkeletonBox(width: 200, height: 14),
          ],
        ),
        const Row(
          spacing: 20,
          children: [
            AppSkeletonBox(width: 80, height: 16),
            AppSkeletonBox(width: 80, height: 16),
            AppSkeletonBox(width: 140, height: 16),
          ],
        ),
        AppResponsiveGrid(
          minItemWidth: context.isMobile ? 140 : 180,
          spacing: context.isMobile ? 12 : 16,
          children: List.generate(
            5,
            (_) => const AppCard(
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  FractionallySizedBox(
                    widthFactor: 0.7,
                    child: AppSkeletonBox(height: 12),
                  ),
                  AppSkeletonBox(width: 60, height: 24),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
