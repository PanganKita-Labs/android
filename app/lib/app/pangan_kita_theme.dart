import 'package:flutter/material.dart';

/// Material mapping of the PanganKita design foundations.
abstract final class PanganKitaTheme {
  /// Geist owns headings, actions, navigation, prices, and emphasized numbers.
  static const emphasisFontFamily = 'Geist';

  /// Satoshi owns body copy, metadata, inputs, captions, and badge labels.
  static const bodyFontFamily = 'Satoshi';

  static const _navigationHeight = 54.0;

  /// Buyer and merchant tabs grow with text and keep a full-size tap target.
  static double navigationHeight(BuildContext context) =>
      MediaQuery.textScalerOf(context)
          .clamp(minScaleFactor: 1)
          .scale(_navigationHeight);

  /// The light prototype theme with the approved two-family typography roles.
  static final light = ThemeData(
    useMaterial3: true,
    fontFamily: bodyFontFamily,
    scaffoldBackgroundColor: PanganKitaColors.surfaceWarm,
    colorScheme: const ColorScheme.light(
      primary: PanganKitaColors.brandPrimary,
      secondary: PanganKitaColors.brandAccent,
      surface: PanganKitaColors.surfaceWarm,
      onSurface: PanganKitaColors.textPrimary,
      error: PanganKitaColors.danger,
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontFamily: emphasisFontFamily,
        fontSize: 36,
        height: 44 / 36,
        fontWeight: FontWeight.w700,
      ),
      headlineLarge: TextStyle(
        fontFamily: emphasisFontFamily,
        fontSize: 28,
        height: 34 / 28,
        fontWeight: FontWeight.w700,
      ),
      headlineMedium: TextStyle(
        fontFamily: emphasisFontFamily,
        fontSize: 22,
        height: 28 / 22,
        fontWeight: FontWeight.w600,
      ),
      headlineSmall: TextStyle(
        fontFamily: emphasisFontFamily,
        fontSize: 18,
        height: 24 / 18,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        fontFamily: emphasisFontFamily,
        fontSize: 16,
        height: 24 / 16,
        fontWeight: FontWeight.w600,
      ),
      displayMedium: TextStyle(
        fontFamily: emphasisFontFamily,
        fontSize: 32,
        fontWeight: FontWeight.w700,
      ),
      displaySmall: TextStyle(
        fontFamily: emphasisFontFamily,
        fontSize: 28,
        fontWeight: FontWeight.w700,
      ),
      titleLarge: TextStyle(
        fontFamily: emphasisFontFamily,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      titleSmall: TextStyle(
        fontFamily: emphasisFontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: TextStyle(fontSize: 16, height: 24 / 16),
      bodyMedium: TextStyle(fontSize: 14, height: 20 / 14),
      bodySmall: TextStyle(fontSize: 12, height: 16 / 12),
      labelLarge: TextStyle(
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w500,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        height: 16 / 12,
        fontWeight: FontWeight.w500,
      ),
      labelSmall: TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: PanganKitaColors.surfaceWarm,
      foregroundColor: PanganKitaColors.textPrimary,
      centerTitle: false,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      labelStyle: TextStyle(
        fontFamily: bodyFontFamily,
        fontWeight: FontWeight.w500,
      ),
      hintStyle: TextStyle(fontFamily: bodyFontFamily),
      filled: true,
      fillColor: Colors.white,
      contentPadding: EdgeInsets.symmetric(
        horizontal: PanganKitaSpacing.md,
        vertical: 14,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(PanganKitaRadii.control),
        ),
        borderSide: BorderSide(color: PanganKitaColors.borderNeutral),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: Colors.transparent,
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          size: 24,
          color: states.contains(WidgetState.selected)
              ? PanganKitaColors.brandPrimary
              : PanganKitaColors.textPrimary,
          fill: 0,
        ),
      ),
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => TextStyle(
          fontFamily: emphasisFontFamily,
          fontSize: 12,
          height: 1.2,
          color: states.contains(WidgetState.selected)
              ? PanganKitaColors.brandPrimary
              : PanganKitaColors.navigationInactive,
          fontWeight: states.contains(WidgetState.selected)
              ? FontWeight.w700
              : FontWeight.w600,
        ),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        textStyle: const TextStyle(
          fontFamily: emphasisFontFamily,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(13)),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        textStyle: const TextStyle(
          fontFamily: emphasisFontFamily,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        textStyle: const TextStyle(
          fontFamily: emphasisFontFamily,
          fontWeight: FontWeight.w600,
        ),
        minimumSize: const Size.fromHeight(48),
        backgroundColor: PanganKitaColors.brandPrimary,
        foregroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(PanganKitaRadii.control),
          ),
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        textStyle: const TextStyle(
          fontFamily: emphasisFontFamily,
          fontWeight: FontWeight.w600,
        ),
        minimumSize: const Size.fromHeight(48),
        foregroundColor: PanganKitaColors.brandPrimary,
        side: const BorderSide(color: PanganKitaColors.brandPrimary),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(PanganKitaRadii.control),
          ),
        ),
      ),
    ),
    cardTheme: const CardThemeData(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: PanganKitaColors.borderNeutral),
        borderRadius: BorderRadius.all(Radius.circular(PanganKitaRadii.card)),
      ),
    ),
  );
}

/// Brand and semantic colors used by the prototype.
abstract final class PanganKitaColors {
  /// Main brand green.
  static const brandPrimary = Color(0xFF1B6B3A);

  /// Strong green for pressed states.
  static const brandPrimaryStrong = Color(0xFF0D4D2B);

  /// Controlled urgency accent.
  static const brandAccent = Color(0xFFF5921B);

  // Reference-screen and repeated UI roles. Values preserve current pixels.
  /// Cool ink used in the approved reference screens.
  static const inkCool = Color(0xFF14313A);

  /// Deep ink used in detailed and account screens.
  static const inkDeep = Color(0xFF10283C);

  /// Reference-screen orange, distinct from the official brand accent.
  static const referenceOrange = Color(0xFFE98412);

  /// Green highlight used in hero details.
  static const highlightGreen = Color(0xFF52A963);

  /// Inactive bottom-navigation label tint.
  static const navigationInactive = Color(0xFF8D8F90);

  /// Muted positive/order-context surface.
  static const positiveSurfaceMuted = Color(0xFFE6F0EB);

  /// Soft positive/confirmation surface.
  static const positiveSurface = Color(0xFFE7F5ED);

  /// Soft information and order-context surface.
  static const informationSurface = Color(0xFFE7F0EB);

  /// Dark attention text for informational pickup contexts.
  static const attentionText = Color(0xFFAD5200);

  /// Cool secondary text used by the reference UI.
  static const textSecondaryCool = Color(0xFF52636B);

  /// Warm page background.
  static const surfaceWarm = Color(0xFFFAF6F0);

  /// Slightly darker warm surface used for contextual panels.
  static const surfaceContainerLow = Color(0xFFF7F3ED);

  /// Primary text color.
  static const textPrimary = Color(0xFF2D2D2D);

  /// Subtle border color.
  static const borderNeutral = Color(0xFFE8E4DF);

  /// Soft badge behind illustrative fixture savings labels.
  static const savingsSurface = Color(0xFFE8F5E9);

  /// Soft badge behind illustrative stock-availability captions.
  static const urgencySurface = Color(0xFFFFEBD5);

  /// Error and destructive action color.
  static const danger = Color(0xFFD32F2F);
}

/// Common layout measurements.
abstract final class PanganKitaSpacing {
  /// Extra-small spacing for compact badges.
  static const xs = 4.0;

  /// Small spacing.
  static const sm = 8.0;

  /// Default page gutter.
  static const md = 16.0;

  /// Large spacing.
  static const lg = 24.0;
}

/// Common surface radii.
abstract final class PanganKitaRadii {
  /// Button and input radius.
  static const control = 12.0;

  /// Card radius.
  static const card = 16.0;
}
