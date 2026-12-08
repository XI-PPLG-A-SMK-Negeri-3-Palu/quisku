import 'package:flutter/material.dart';

class AppMotion {
  const AppMotion._();

  static const Duration fast = Duration(milliseconds: 140);
  static const Duration feedback = Duration(milliseconds: 180);
  static const Duration questionSwitch = Duration(milliseconds: 220);
  static const Duration stageSwitch = Duration(milliseconds: 240);
  static const Duration initialEntrance = Duration(milliseconds: 280);

  static const Curve standard = Curves.easeOutCubic;
  static const Curve exit = Curves.easeInCubic;

  /// Jarak geser mikro standar Material 3 Shared-Axis (~4-5%) agar halus & tidak lebay
  static const double verticalTravel = 0.045;
  static const double horizontalTravel = 0.055;
}

class AppColors {
  const AppColors._();

  // Rosewater Sakura — Pink Pastel Terbatas (1 keluarga warna primer + netral hangat)
  static const Color canvas = Color(0xFFFBF6F7);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color blushWash = Color(0xFFF5E3E8);
  static const Color sakuraPetal = Color(0xFFEDD0D9);
  static const Color sakuraCore = Color(0xFFE1B4C2);
  static const Color primary = Color(0xFFC96881);
  static const Color primaryDeep = Color(0xFFB0546C);
  static const Color hairline = Color(0xFFE9DADF);

  // Tinta Netral Hangat
  static const Color inkPrimary = Color(0xFF23181C);
  static const Color inkSecondary = Color(0xFF6F5C63);
  static const Color inkMuted = Color(0xFF96838A);

  // Semantik Umpan Balik (hanya dipakai saat status Benar / Salah)
  static const Color success = Color(0xFF2B6A4A);
  static const Color successSoft = Color(0xFFEFF7F2);
  static const Color successBorder = Color(0xFFBDDCC8);

  static const Color error = Color(0xFFA62639);
  static const Color errorSoft = Color(0xFFFCF0F2);
  static const Color errorBorder = Color(0xFFEBB8C0);
}

class AppTypography {
  const AppTypography._();

  static const String displayFontFamily = 'Playfair Display';
  static const List<String> displayFallback = <String>[
    'Georgia',
    'Times New Roman',
    'serif',
  ];

  static const String sansFontFamily = 'Plus Jakarta Sans';
  static const List<String> sansFallback = <String>[
    'Segoe UI',
    'Roboto',
    'sans-serif',
  ];

  static const TextStyle brandWordmark = TextStyle(
    fontFamily: displayFontFamily,
    fontFamilyFallback: displayFallback,
    fontSize: 56,
    fontWeight: FontWeight.w600,
    letterSpacing: -1.1,
    height: 1.04,
    color: AppColors.inkPrimary,
  );

  static const TextStyle questionHeading = TextStyle(
    fontFamily: displayFontFamily,
    fontFamilyFallback: displayFallback,
    fontSize: 24,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
    height: 1.38,
    color: AppColors.inkPrimary,
  );

  static const TextStyle scoreDisplay = TextStyle(
    fontFamily: displayFontFamily,
    fontFamilyFallback: displayFallback,
    fontSize: 72,
    fontWeight: FontWeight.w600,
    letterSpacing: -2.0,
    height: 1.0,
    color: AppColors.inkPrimary,
    fontFeatures: <FontFeature>[FontFeature.tabularFigures()],
  );

  static const TextStyle kicker = TextStyle(
    fontFamily: sansFontFamily,
    fontFamilyFallback: sansFallback,
    fontSize: 11.5,
    fontWeight: FontWeight.w600,
    letterSpacing: 2.0,
    color: AppColors.primaryDeep,
  );
}

class AppTheme {
  const AppTheme._();

  static ThemeData get light {
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: Colors.white,
      surface: AppColors.surface,
      onSurface: AppColors.inkPrimary,
      error: AppColors.error,
      onError: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: AppTypography.sansFontFamily,
      fontFamilyFallback: AppTypography.sansFallback,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.canvas,
      dividerColor: AppColors.hairline,
      splashFactory: InkRipple.splashFactory,
      textTheme: const TextTheme(
        bodyLarge: TextStyle(
          fontSize: 15.5,
          fontWeight: FontWeight.w400,
          color: AppColors.inkPrimary,
          height: 1.6,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.inkSecondary,
          height: 1.55,
        ),
        titleMedium: TextStyle(
          fontSize: 15.5,
          fontWeight: FontWeight.w600,
          color: AppColors.inkPrimary,
          height: 1.35,
        ),
        labelLarge: TextStyle(
          fontSize: 14.5,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith<Color>((
            Set<WidgetState> states,
          ) {
            if (states.contains(WidgetState.disabled)) {
              return AppColors.blushWash;
            }
            if (states.contains(WidgetState.hovered) ||
                states.contains(WidgetState.pressed)) {
              return AppColors.primaryDeep;
            }
            return AppColors.primary;
          }),
          foregroundColor: const WidgetStatePropertyAll<Color>(Colors.white),
          elevation: const WidgetStatePropertyAll<double>(0),
          minimumSize: const WidgetStatePropertyAll<Size>(Size.fromHeight(52)),
          padding: const WidgetStatePropertyAll<EdgeInsetsGeometry>(
            EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          ),
          shape: WidgetStatePropertyAll<OutlinedBorder>(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)),
          ),
          textStyle: const WidgetStatePropertyAll<TextStyle>(
            TextStyle(
              fontFamily: AppTypography.sansFontFamily,
              fontFamilyFallback: AppTypography.sansFallback,
              fontSize: 14.5,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith<Color>((
            Set<WidgetState> states,
          ) {
            if (states.contains(WidgetState.hovered) ||
                states.contains(WidgetState.pressed)) {
              return AppColors.blushWash;
            }
            return AppColors.surface;
          }),
          foregroundColor: const WidgetStatePropertyAll<Color>(
            AppColors.inkPrimary,
          ),
          side: const WidgetStatePropertyAll<BorderSide>(
            BorderSide(color: AppColors.hairline, width: 1.1),
          ),
          elevation: const WidgetStatePropertyAll<double>(0),
          minimumSize: const WidgetStatePropertyAll<Size>(Size.fromHeight(50)),
          padding: const WidgetStatePropertyAll<EdgeInsetsGeometry>(
            EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          ),
          shape: WidgetStatePropertyAll<OutlinedBorder>(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)),
          ),
          textStyle: const WidgetStatePropertyAll<TextStyle>(
            TextStyle(
              fontFamily: AppTypography.sansFontFamily,
              fontFamilyFallback: AppTypography.sansFallback,
              fontSize: 14.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
