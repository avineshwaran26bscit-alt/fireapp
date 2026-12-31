import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  // Core brand palette: Red, White, and Dark Navy Blue
  static const fireRed = Color(0xFFDC2626);
  static const fireRedDark = Color(0xFFB91C1C);
  static const darkNavy = Color(0xFF0F172A);
  static const navyElevated = Color(0xFF1E293B);
  static const navyMuted = Color(0xFF334155);
  static const pureWhite = Color(0xFFFFFFFF);
  static const offWhite = Color(0xFFF8FAFC);
  static const slateBorder = Color(0xFFE2E8F0);
  static const safeGreen = Color(0xFF16A34A);
  static const amber = Color(0xFFF59E0B);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: fireRed,
          primary: fireRed,
          onPrimary: pureWhite,
          secondary: darkNavy,
          onSecondary: pureWhite,
          surface: offWhite,
          onSurface: darkNavy,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: offWhite,
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          backgroundColor: darkNavy,
          foregroundColor: pureWhite,
          surfaceTintColor: Colors.transparent,
          iconTheme: IconThemeData(color: pureWhite, size: 24),
          titleTextStyle: TextStyle(
            color: pureWhite,
            fontSize: 20,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.2,
          ),
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          color: pureWhite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: slateBorder, width: 1.2),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: pureWhite,
          indicatorColor: fireRed.withValues(alpha: 0.14),
          height: 70,
          iconTheme: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const IconThemeData(color: fireRed, size: 26);
            }
            return const IconThemeData(color: darkNavy, size: 24);
          }),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const TextStyle(
                color: fireRed,
                fontWeight: FontWeight.w700,
                fontSize: 12,
              );
            }
            return const TextStyle(
              color: navyMuted,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            );
          }),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: fireRed,
            foregroundColor: pureWhite,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            textStyle: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
        dividerTheme: const DividerThemeData(color: slateBorder, thickness: 1),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: fireRed,
          primary: fireRed,
          onPrimary: pureWhite,
          secondary: pureWhite,
          onSecondary: darkNavy,
          surface: darkNavy,
          onSurface: pureWhite,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: darkNavy,
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          backgroundColor: navyElevated,
          foregroundColor: pureWhite,
          surfaceTintColor: Colors.transparent,
          iconTheme: IconThemeData(color: pureWhite, size: 24),
          titleTextStyle: TextStyle(
            color: pureWhite,
            fontSize: 20,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.2,
          ),
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          color: navyElevated,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: navyMuted, width: 1.2),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: navyElevated,
          indicatorColor: fireRed.withValues(alpha: 0.25),
          height: 70,
          iconTheme: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const IconThemeData(color: fireRed, size: 26);
            }
            return const IconThemeData(color: Colors.white70, size: 24);
          }),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const TextStyle(
                color: pureWhite,
                fontWeight: FontWeight.w700,
                fontSize: 12,
              );
            }
            return const TextStyle(
              color: Colors.white70,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            );
          }),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: fireRed,
            foregroundColor: pureWhite,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            textStyle: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      );
}
