import 'package:material_ui/material_ui.dart';

class AppTheme {
  static const Color sienna = Color(0xFFB5482A);
  static const Color lapis = Color(0xFF234E8C);
  static const Color ochre = Color(0xFFC2882A);
  static const Color malachite = Color(0xFF2E6F5E);

  static const Color parchment = Color(0xFFFAF6F0);
  static const Color parchmentCard = Color(0xFFFFFFFF);
  static const Color parchmentSurfaceAlt = Color(0xFFF2ECE2);
  static const Color ink = Color(0xFF1E1A17);
  static const Color inkMuted = Color(0xFF63584E);
  static const Color hairlineLight = Color(0xFFE4DBD0);

  static const Color galleryDark = Color(0xFF141210);
  static const Color galleryCard = Color(0xFF1F1B18);
  static const Color gallerySurfaceAlt = Color(0xFF2A2420);
  static const Color creamText = Color(0xFFF3ECE3);
  static const Color mutedDarkText = Color(0xFFB6A99C);
  static const Color hairlineDark = Color(0xFF352E28);

  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: sienna,
      brightness: Brightness.light,
      primary: sienna,
      onPrimary: Colors.white,
      secondary: lapis,
      onSecondary: Colors.white,
      tertiary: ochre,
      onTertiary: Colors.white,
      surface: parchment,
      onSurface: ink,
      onSurfaceVariant: inkMuted,
      outlineVariant: hairlineLight,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: parchment,
      appBarTheme: const AppBarTheme(
        backgroundColor: parchment,
        foregroundColor: ink,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: ink,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.4,
        ),
      ),
      cardTheme: CardThemeData(
        color: parchmentCard,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: hairlineLight, width: 1),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: parchmentSurfaceAlt,
        selectedColor: sienna.withValues(alpha: 0.14),
        labelStyle: const TextStyle(
          color: ink,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        side: const BorderSide(color: hairlineLight),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: parchmentCard,
        indicatorColor: sienna.withValues(alpha: 0.15),
        elevation: 0,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? sienna : inkMuted,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(color: selected ? sienna : inkMuted);
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: parchmentCard,
        hintStyle: const TextStyle(color: inkMuted),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: hairlineLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: hairlineLight),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: sienna, width: 1.5),
        ),
      ),
      dividerTheme: const DividerThemeData(color: hairlineLight, thickness: 1),
    );
  }

  static ThemeData dark() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: sienna,
      brightness: Brightness.dark,
      primary: const Color(0xFFE88B6D),
      onPrimary: const Color(0xFF2B1209),
      secondary: const Color(0xFF8EB4F0),
      onSecondary: const Color(0xFF0E1D33),
      tertiary: const Color(0xFFE6B85C),
      onTertiary: const Color(0xFF2C1E05),
      surface: galleryDark,
      onSurface: creamText,
      onSurfaceVariant: mutedDarkText,
      outlineVariant: hairlineDark,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: galleryDark,
      appBarTheme: const AppBarTheme(
        backgroundColor: galleryDark,
        foregroundColor: creamText,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: creamText,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.4,
        ),
      ),
      cardTheme: CardThemeData(
        color: galleryCard,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: hairlineDark, width: 1),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: gallerySurfaceAlt,
        selectedColor: const Color(0xFFE88B6D).withValues(alpha: 0.22),
        labelStyle: const TextStyle(
          color: creamText,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        side: const BorderSide(color: hairlineDark),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: galleryCard,
        indicatorColor: const Color(0xFFE88B6D).withValues(alpha: 0.2),
        elevation: 0,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? const Color(0xFFE88B6D) : mutedDarkText,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? const Color(0xFFE88B6D) : mutedDarkText,
          );
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: galleryCard,
        hintStyle: const TextStyle(color: mutedDarkText),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: hairlineDark),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: hairlineDark),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFE88B6D), width: 1.5),
        ),
      ),
      dividerTheme: const DividerThemeData(color: hairlineDark, thickness: 1),
    );
  }
}
