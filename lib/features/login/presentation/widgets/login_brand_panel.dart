import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/l10n/app_localizations.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/brand/app_logo.dart';

/// Panel de marca del login: logo, propuesta de valor y beneficios.
/// Solo se muestra en escritorio.
class LoginBrandPanel extends StatelessWidget {
  const LoginBrandPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ColoredBox(
      color: AppTheme.brandPanel,
      child: LayoutBuilder(
        builder: (context, constraints) {
          // En paneles angostos (escritorio pequeño) se reduce el título y el aire.
          final isCompact = constraints.maxWidth < 600;
          final padding = isCompact ? 40.0 : 64.0;

          // Desplazable para pantallas bajas; los Spacer siguen centrando
          // el contenido cuando sobra alto.
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Padding(
                  padding: EdgeInsets.all(padding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AppLogo(),
                      const Spacer(flex: 3),
                      const SizedBox(height: 40),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 520),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.loginHeadline,
                              style: AppText.h1.copyWith(
                                fontSize: isCompact ? 34 : 44,
                                height: 1.15,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 24),
                            Text(
                              l10n.loginDescription,
                              style: AppText.body1.copyWith(
                                fontSize: isCompact ? 16 : 17,
                                height: 1.6,
                                color: AppTheme.text.withValues(alpha: 0.8),
                              ),
                            ),
                            const SizedBox(height: 28),
                            _BenefitItem(
                              icon: LucideIcons.mail,
                              text: l10n.loginFeatureBankNotification,
                            ),
                            _BenefitItem(
                              icon: LucideIcons.userPlus,
                              text: l10n.loginFeatureAutoCustomers,
                            ),
                            _BenefitItem(
                              icon: LucideIcons.triangleAlert,
                              text: l10n.loginFeatureAlerts,
                            ),
                          ],
                        ),
                      ),
                      const Spacer(flex: 2),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _BenefitItem extends StatelessWidget {
  const _BenefitItem({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppTheme.text),
          const SizedBox(width: 10),
          Flexible(
            child: Text(text, style: AppText.body1.copyWith(fontSize: 15)),
          ),
        ],
      ),
    );
  }
}
