import 'package:flutter/widgets.dart';

/// Tamaños de pantalla de la app. Usar siempre estos breakpoints en lugar de
/// anchos sueltos en cada widget.
enum ScreenSize { mobile, tablet, desktop }

abstract final class Breakpoints {
  /// Desde este ancho se considera tablet.
  static const double tablet = 600;

  /// Desde este ancho se considera escritorio.
  static const double desktop = 1024;

  static ScreenSize of(double width) {
    if (width >= desktop) return ScreenSize.desktop;
    if (width >= tablet) return ScreenSize.tablet;
    return ScreenSize.mobile;
  }
}

extension ResponsiveContext on BuildContext {
  ScreenSize get screenSize => Breakpoints.of(MediaQuery.sizeOf(this).width);
  bool get isMobile => screenSize == ScreenSize.mobile;
  bool get isTablet => screenSize == ScreenSize.tablet;
  bool get isDesktop => screenSize == ScreenSize.desktop;
}
