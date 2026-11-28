import 'package:flutter/material.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';
import 'package:sinpe_verify_admin_web/core/utils/responsive.dart';
import 'package:sinpe_verify_admin_web/features/login/presentation/widgets/login_brand_panel.dart';
import 'package:sinpe_verify_admin_web/features/login/presentation/widgets/login_form.dart';
import 'package:sinpe_verify_admin_web/shared/widgets/brand/app_logo.dart';

/// Pantalla de inicio de sesión (referencia: docs/diseno/pantallas/01_login.png).
///
/// - Escritorio: panel de marca a la izquierda y formulario a la derecha.
/// - Tablet y móvil: solo el formulario, con el logo arriba.
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final screenSize = Breakpoints.of(constraints.maxWidth);
          final isDesktop = screenSize == ScreenSize.desktop;

          return Row(
            children: [
              if (isDesktop) const Expanded(child: LoginBrandPanel()),
              Expanded(
                child: _FormArea(
                  showLogo: !isDesktop,
                  isMobile: screenSize == ScreenSize.mobile,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _FormArea extends StatelessWidget {
  const _FormArea({required this.showLogo, required this.isMobile});

  final bool showLogo;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 20 : 40,
            vertical: isMobile ? 32 : 48,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (showLogo) ...[
                  const AppLogo(),
                  SizedBox(height: isMobile ? 32 : 40),
                ],
                const LoginForm(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
