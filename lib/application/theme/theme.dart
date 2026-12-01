import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Colores del sistema de diseño accesibles desde `context.cs.<color>`.
extension AppColorScheme on ColorScheme {
  // ** Base ** //
  Color get bg => AppTheme.bg;
  Color get surfaceBase => AppTheme.surface;
  Color get primaryBase => AppTheme.primary;
  Color get text => AppTheme.text;
  Color get textMuted => AppTheme.textMuted;
  Color get border => AppTheme.border;
  Color get brandPanel => AppTheme.brandPanel;

  // ** Estados de transacción ** //
  Color get successBg => AppTheme.successBg;
  Color get successFg => AppTheme.successFg;
  Color get pendingBg => AppTheme.pendingBg;
  Color get pendingFg => AppTheme.pendingFg;
  Color get alertBg => AppTheme.alertBg;
  Color get alertFg => AppTheme.alertFg;
  Color get neutralBg => AppTheme.neutralBg;
  Color get neutralFg => AppTheme.neutralFg;

  // ** Menú lateral del comercio ** //
  Color get menuText => AppTheme.menuText;
  Color get menuActiveText => AppTheme.menuActiveText;
  Color get menuActiveBg => AppTheme.menuActiveBg;
  Color get menuHover => AppTheme.menuHover;
  Color get menuSectionText => AppTheme.menuSectionText;
  Color get menuTagBg => AppTheme.menuTagBg;

  // ** Panel Super Admin ** //
  Color get adminSidebar => AppTheme.adminSidebar;
  Color get adminSidebarActive => AppTheme.adminSidebarActive;
  Color get adminSidebarHover => AppTheme.adminSidebarHover;
  Color get adminSidebarText => AppTheme.adminSidebarText;
  Color get adminSidebarTextStrong => AppTheme.adminSidebarTextStrong;
  Color get adminSidebarSectionText => AppTheme.adminSidebarSectionText;
  Color get adminSidebarMuted => AppTheme.adminSidebarMuted;
  Color get adminAccent => AppTheme.adminAccent;
  Color get adminLogoBg => AppTheme.adminLogoBg;
  Color get overlayShadow => AppTheme.overlayShadow;
  Color get textSubtle => AppTheme.textSubtle;
  Color get borderStrong => AppTheme.borderStrong;
  Color get primaryHover => AppTheme.primaryHover;
  Color get primarySoft => AppTheme.primarySoft;
  Color get borderHover => AppTheme.borderHover;
  Color get rowHover => AppTheme.rowHover;
  Color get overlayBarrier => AppTheme.overlayBarrier;
  Color get toastBg => AppTheme.toastBg;
  Color get successDot => AppTheme.successDot;
  Color get warningDot => AppTheme.warningDot;
  Color get dangerDot => AppTheme.dangerDot;
  Color get warningSurface => AppTheme.warningSurface;
  Color get warningBorder => AppTheme.warningBorder;
  Color get dangerSurface => AppTheme.dangerSurface;
  Color get dangerBorder => AppTheme.dangerBorder;
}

class AppTheme {
  // ** Colors ** //
  // Base
  static const Color bg = Color(0xFFF7F8F6); // Fondo general
  static const Color surface = Color(0xFFFFFFFF); // Tarjetas, tablas, modales
  /// Acciones principales, ítem activo
  static const Color primary = Color(0xFF426B62);
  static const Color text = Color(0xFF26332F); // Texto principal
  /// Texto secundario, etiquetas
  static const Color textMuted = Color(0xFF87918C);
  static const Color border = Color(0xFFE8ECE9); // Bordes y divisores
  // Tomados del prototipo (no están en el SPEC):
  /// Texto secundario sobre blanco (.mu)
  static const Color textSubtle = Color(0xFF5E6964);
  /// Borde de botones secundarios
  static const Color borderStrong = Color(0xFFD5DBD7);
  /// Hover de botones de texto verdes
  static const Color primaryHover = Color(0xFFEEF4F2);
  /// Fondo de una opción seleccionada (tarjetas de opción)
  static const Color primarySoft = Color(0xFFF6FAF8);
  /// Borde de chips con el mouse encima
  static const Color borderHover = Color(0xFFC9D1CC);
  /// Fila de tabla con el mouse encima
  static const Color rowHover = Color(0xFFFAFBFA);
  /// Fondo detrás de los diálogos: rgba(38,51,47,.38)
  static const Color overlayBarrier = Color(0x6126332F);
  /// Avisos breves (toasts)
  static const Color toastBg = Color(0xFF26332F);
  /// Panel de marca (login). Tomado del prototipo
  static const Color brandPanel = Color(0xFFE7EFEC);

  // Estados de transacción
  static const Color successBg = Color(0xFFDDF3E5); // Verificado
  static const Color successFg = Color(0xFF28734C);
  static const Color pendingBg = Color(0xFFFFF1CE); // Pendiente
  static const Color pendingFg = Color(0xFF7A4E00);
  static const Color alertBg = Color(0xFFFCE4E2); // Observado y errores
  static const Color alertFg = Color(0xFFA3241A);
  static const Color neutralBg = Color(0xFFECEEF0); // Duplicado
  static const Color neutralFg = Color(0xFF46525C);

  // Indicadores (puntos de estado) y tarjetas resaltadas. Tomados del prototipo.
  static const Color successDot = Color(0xFF2E9A62);
  static const Color warningDot = Color(0xFFD99A1E);
  static const Color dangerDot = Color(0xFFC2362B);
  static const Color warningSurface = Color(0xFFFFFBF0);
  static const Color warningBorder = Color(0xFFF2D891);
  static const Color dangerSurface = Color(0xFFFDF5F4);
  static const Color dangerBorder = Color(0xFFF3C4BF);

  // Menú lateral del comercio (tomados del prototipo)
  static const Color menuText = Color(0xFF3E4A46);
  static const Color menuActiveText = Color(0xFF2F5048);
  static const Color menuActiveBg = brandPanel;
  static const Color menuHover = Color(0xFFF3F5F4);
  static const Color menuSectionText = Color(0xFF5E6964);
  static const Color menuTagBg = Color(0xFFF0F2F1);

  // Panel Super Admin
  static const Color adminSidebar = Color(0xFF1C2422);
  /// Ítem activo y bordes
  static const Color adminSidebarActive = Color(0xFF2E3B37);
  static const Color adminSidebarHover = Color(0xFF26302D);
  static const Color adminSidebarText = Color(0xFFC8D0CC);
  static const Color adminSidebarTextStrong = Color(0xFFE8ECEA);
  static const Color adminSidebarSectionText = Color(0xFF8E9A95);
  static const Color adminSidebarMuted = Color(0xFFA3ADA8);
  /// Etiqueta ADMIN y contadores
  static const Color adminAccent = Color(0xFFF2C66B);
  static const Color adminLogoBg = Color(0xFF7FB3A6);

  // Capas flotantes (menús desplegables). Tomado del prototipo: rgba(20,30,27,.14)
  static const Color overlayShadow = Color(0x24141E1B);

  // ** Radius ** //
  static const double radiusSm = 8;
  static const double radiusMd = 10;
  static const double radiusLg = 12;

  // ** Text Theme ** //
  // Manrope para títulos; Inter para interfaz y datos.
  // Escala: 28 / 20 / 16 / 14 / 12.
  static TextTheme get textTheme => TextTheme(
    // Títulos (Manrope)
    headlineMedium: GoogleFonts.manrope(
      fontSize: 28,
      height: 36 / 28,
      fontWeight: FontWeight.w700,
      color: text,
    ),
    titleLarge: GoogleFonts.manrope(
      fontSize: 20,
      height: 28 / 20,
      fontWeight: FontWeight.w700,
      color: text,
    ),
    titleMedium: GoogleFonts.manrope(
      fontSize: 16,
      height: 24 / 16,
      fontWeight: FontWeight.w600,
      color: text,
    ),
    // Interfaz y datos (Inter)
    bodyLarge: GoogleFonts.inter(
      fontSize: 16,
      height: 24 / 16,
      fontWeight: FontWeight.w400,
      color: text,
    ),
    bodyMedium: GoogleFonts.inter(
      fontSize: 14,
      height: 20 / 14,
      fontWeight: FontWeight.w400,
      color: text,
    ),
    bodySmall: GoogleFonts.inter(
      fontSize: 12,
      height: 16 / 12,
      fontWeight: FontWeight.w400,
      color: textMuted,
    ),
    labelLarge: GoogleFonts.inter(
      fontSize: 14,
      height: 20 / 14,
      fontWeight: FontWeight.w600,
      color: text,
    ),
    labelMedium: GoogleFonts.inter(
      fontSize: 12,
      height: 16 / 12,
      fontWeight: FontWeight.w500,
      color: textMuted,
    ),
  );

  // ** Theme ** //
  static ThemeData build() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: primary,
      primary: primary,
      onPrimary: surface,
      surface: surface,
      onSurface: text,
      onSurfaceVariant: textMuted,
      outline: border,
      outlineVariant: border,
      error: alertFg,
      onError: surface,
      errorContainer: alertBg,
      onErrorContainer: alertFg,
    );

    final borderSide = const BorderSide(color: border);

    return ThemeData(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: bg,
      // En escritorio Flutter usa densidad compacta (botones 8 px más bajos).
      // Se fija la estándar para respetar los altos del diseño (36 / 44 px).
      visualDensity: VisualDensity.standard,
      textTheme: textTheme,
      dividerTheme: const DividerThemeData(
        color: border,
        thickness: 1,
        space: 1,
      ),
      // Separación con bordes, no con sombras.
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLg),
          side: borderSide,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        // Como `.in` del prototipo: 44 px de alto, borde gris medio.
        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        errorStyle: textTheme.bodySmall!.copyWith(
          color: alertFg,
          fontWeight: FontWeight.w500,
        ),
        hintStyle: textTheme.bodyMedium!.copyWith(color: textMuted),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSm),
          borderSide: const BorderSide(color: borderStrong),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSm),
          borderSide: const BorderSide(color: primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSm),
          borderSide: const BorderSide(color: alertFg),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSm),
          borderSide: const BorderSide(color: alertFg, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: surface,
          textStyle: textTheme.labelLarge,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusSm),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: text,
          textStyle: textTheme.labelLarge,
          side: borderSide,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusSm),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primary,
          textStyle: textTheme.labelLarge,
        ),
      ),
    );
  }
}

class AppText {
  // ** Títulos ** //
  static TextStyle get h1 => AppTheme.textTheme.headlineMedium!; // 28
  static TextStyle get h2 => AppTheme.textTheme.titleLarge!; // 20
  static TextStyle get h3 => AppTheme.textTheme.titleMedium!; // 16

  // ** Cuerpo ** //
  static TextStyle get body1 => AppTheme.textTheme.bodyLarge!; // 16
  static TextStyle get body2 => AppTheme.textTheme.bodyMedium!; // 14
  static TextStyle get caption => AppTheme.textTheme.bodySmall!; // 12
  static TextStyle get button => AppTheme.textTheme.labelLarge!; // 14

  // ** Montos ** //
  // Cifras tabulares y semibold: el monto es el dato más visible de cada pago.
  static TextStyle amount({double fontSize = 16}) => GoogleFonts.inter(
    fontSize: fontSize,
    fontWeight: FontWeight.w600,
    color: AppTheme.text,
    fontFeatures: const [FontFeature.tabularFigures()],
  );
}
