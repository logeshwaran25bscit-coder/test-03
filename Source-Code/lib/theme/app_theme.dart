import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  static const Color purple = Color(0xFF6E4BE8);
  static const Color purpleDeep = Color(0xFF5233C4);
  static const Color teal = Color(0xFF14A6A0);
  static const Color tealDeep = Color(0xFF0E807C);
  static const Color lavender = Color(0xFFF5F2FB);
  static const Color lavenderCard = Color(0xFFFFFFFF);
  static const Color lavenderSurfaceAlt = Color(0xFFEBE5F7);
  static const Color ink = Color(0xFF231D35);
  static const Color inkMuted = Color(0xFF6B6280);
  static const Color hairlineLight = Color(0xFFE2DAF0);

  static const Color plumDark = Color(0xFF161224);
  static const Color plumCard = Color(0xFF211B35);
  static const Color plumSurfaceAlt = Color(0xFF2C2446);
  static const Color creamText = Color(0xFFF3EFFB);
  static const Color mutedDarkText = Color(0xFFB8AECB);
  static const Color hairlineDark = Color(0xFF382F52);

  static const double cardRadius = 24;
  static const double buttonRadius = 16;

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [purple, teal],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static ThemeData light() => _build(
        brightness: Brightness.light,
        seed: purple,
        primary: purple,
        onPrimary: Colors.white,
        secondary: teal,
        onSecondary: Colors.white,
        tertiary: const Color(0xFF9B7BE8),
        onTertiary: Colors.white,
        surface: lavender,
        card: lavenderCard,
        surfaceAlt: lavenderSurfaceAlt,
        onSurface: ink,
        onSurfaceVariant: inkMuted,
        outlineVariant: hairlineLight,
        indicator: purple.withValues(alpha: 0.12),
      );

  static ThemeData dark() => _build(
        brightness: Brightness.dark,
        seed: const Color(0xFFB59BFF),
        primary: const Color(0xFFB59BFF),
        onPrimary: const Color(0xFF26143F),
        secondary: const Color(0xFF5CD9D1),
        onSecondary: const Color(0xFF0A2D2B),
        tertiary: const Color(0xFFD0BCFF),
        onTertiary: const Color(0xFF2A1B4A),
        surface: plumDark,
        card: plumCard,
        surfaceAlt: plumSurfaceAlt,
        onSurface: creamText,
        onSurfaceVariant: mutedDarkText,
        outlineVariant: hairlineDark,
        indicator: const Color(0xFFB59BFF).withValues(alpha: 0.18),
      );

  static ThemeData _build({
    required Brightness brightness,
    required Color seed,
    required Color primary,
    required Color onPrimary,
    required Color secondary,
    required Color onSecondary,
    required Color tertiary,
    required Color onTertiary,
    required Color surface,
    required Color card,
    required Color surfaceAlt,
    required Color onSurface,
    required Color onSurfaceVariant,
    required Color outlineVariant,
    required Color indicator,
  }) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: brightness,
      primary: primary,
      onPrimary: onPrimary,
      secondary: secondary,
      onSecondary: onSecondary,
      tertiary: tertiary,
      onTertiary: onTertiary,
      surface: surface,
      onSurface: onSurface,
      onSurfaceVariant: onSurfaceVariant,
      outlineVariant: outlineVariant,
    );

    final baseText = Typography.material2021(
      platform: defaultTargetPlatform,
      colorScheme: colorScheme,
    );
    final textTheme = (brightness == Brightness.light
            ? baseText.black
            : baseText.white)
        .apply(fontFamily: 'Roboto')
        .copyWith(
          displayLarge: baseText.black.displayLarge?.copyWith(letterSpacing: -1),
          displayMedium:
              baseText.black.displayMedium?.copyWith(letterSpacing: -0.6),
          headlineSmall:
              baseText.black.headlineSmall?.copyWith(letterSpacing: -0.4),
          titleLarge: baseText.black.titleLarge?.copyWith(letterSpacing: -0.3),
          titleMedium: baseText.black.titleMedium?.copyWith(letterSpacing: -0.2),
          bodyMedium: baseText.black.bodyMedium?.copyWith(height: 1.45),
          bodySmall: baseText.black.bodySmall?.copyWith(height: 1.4),
        )
        .apply(
          fontFamilyFallback: const [
            'Segoe UI',
            'Helvetica Neue',
            'Arial',
            'sans-serif',
          ],
        );

    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(buttonRadius),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: 'Roboto',
      textTheme: textTheme,
      pageTransitionsTheme: PageTransitionsTheme(
        builders: {
          for (final platform in TargetPlatform.values)
            platform: FadeForwardsPageTransitionsBuilder(),
        },
      ),
      scaffoldBackgroundColor: surface,
      appBarTheme: AppBarTheme(
        backgroundColor: surface,
        foregroundColor: onSurface,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          color: onSurface,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.4,
        ),
      ),
      cardTheme: CardThemeData(
        color: card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardRadius),
          side: BorderSide(color: outlineVariant, width: 1),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: surfaceAlt,
        selectedColor: primary.withValues(alpha: 0.16),
        labelStyle: TextStyle(
          color: onSurface,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        side: BorderSide(color: outlineVariant),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: card,
        indicatorColor: indicator,
        elevation: 0,
        useIndicator: true,
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        selectedIconTheme: IconThemeData(color: primary, size: 22),
        unselectedIconTheme:
            IconThemeData(color: onSurfaceVariant, size: 22),
        selectedLabelTextStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: primary,
        ),
        unselectedLabelTextStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: onSurfaceVariant,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: onPrimary,
          shape: buttonShape,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primary,
          side: BorderSide(color: outlineVariant),
          shape: buttonShape,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: card,
        hintStyle: TextStyle(color: onSurfaceVariant),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: primary, width: 1.5),
        ),
      ),
      dividerTheme: DividerThemeData(color: outlineVariant, thickness: 1),
    );
  }
}
