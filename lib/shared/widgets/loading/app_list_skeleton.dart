import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/layout/app_card.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/loading/app_skeleton_box.dart';

/// Esqueleto de carga de un listado (tabla o lista): renglones con nombre,
/// estado y botones.
class AppListSkeleton extends StatelessWidget {
  const AppListSkeleton({super.key, this.rows = 5});

  final int rows;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          for (var i = 0; i < rows; i++) ...[
            if (i > 0) const Divider(height: 1),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                spacing: 16,
                children: [
                  Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 6,
                      children: [
                        FractionallySizedBox(
                          widthFactor: 0.7,
                          child: AppSkeletonBox(height: 14),
                        ),
                        AppSkeletonBox(width: 64, height: 12),
                      ],
                    ),
                  ),
                  AppSkeletonBox(width: 64, height: 24, radius: 12),
                  Expanded(flex: 2, child: AppSkeletonBox(height: 12)),
                  AppSkeletonBox(width: 52, height: 36),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
