import 'package:flutter/material.dart';
import 'package:expense_tracker/widgets/home_page.dart';

// Custom color scheme using the specified gradient colors
final kLightColorScheme = ColorScheme(
  brightness: Brightness.light,
  primary: const Color(0xFFFEAC5E),
  onPrimary: Colors.black,
  primaryContainer: const Color(0xFFFEAC5E).withOpacity(0.1),
  onPrimaryContainer: const Color(0xFFFEAC5E),
  secondary: const Color(0xFFC779D0),
  onSecondary: Colors.black,
  secondaryContainer: const Color(0xFFC779D0).withOpacity(0.1),
  onSecondaryContainer: const Color(0xFFC779D0),
  tertiary: const Color(0xFF4BC0C8),
  onTertiary: Colors.black,
  tertiaryContainer: const Color(0xFF4BC0C8).withOpacity(0.1),
  onTertiaryContainer: const Color(0xFF4BC0C8),
  error: const Color(0xFFEF4444),
  onError: Colors.white,
  errorContainer: const Color(0xFFEF4444).withOpacity(0.1),
  onErrorContainer: const Color(0xFFEF4444),
  surface: Colors.white,
  onSurface: Colors.black,
  surfaceVariant: Colors.grey.shade100,
  onSurfaceVariant: Colors.grey.shade700,
  outline: Colors.grey.shade400,
  outlineVariant: Colors.grey.shade300,
  shadow: Colors.black.withOpacity(0.1),
  scrim: Colors.black.withOpacity(0.5),
  inverseSurface: Colors.grey.shade900,
  onInverseSurface: Colors.white,
  inversePrimary: const Color(0xFFFEAC5E),
  surfaceTint: const Color(0xFFFEAC5E),
);

final kDarkColorScheme = ColorScheme(
  brightness: Brightness.dark,
  primary: const Color(0xFF1E40AF), // Professional dark blue
  onPrimary: Colors.white,
  primaryContainer: const Color(0xFF1E40AF).withOpacity(0.3),
  onPrimaryContainer: const Color(0xFF1E40AF),
  secondary: const Color(0xFF3B82F6), // Lighter blue
  onSecondary: Colors.white,
  secondaryContainer: const Color(0xFF3B82F6).withOpacity(0.3),
  onSecondaryContainer: const Color(0xFF3B82F6),
  tertiary: const Color(0xFF06B6D4), // Cyan
  onTertiary: Colors.white,
  tertiaryContainer: const Color(0xFF06B6D4).withOpacity(0.2),
  onTertiaryContainer: const Color(0xFF06B6D4),
  error: const Color(0xFFF87171),
  onError: Colors.black,
  errorContainer: const Color(0xFFF87171).withOpacity(0.2),
  onErrorContainer: const Color(0xFFF87171),
  surface: const Color(0xFF0F172A), // Darker surface
  onSurface: Colors.white,
  surfaceVariant: Colors.grey.shade800,
  onSurfaceVariant: Colors.grey.shade300,
  outline: Colors.grey.shade600,
  outlineVariant: Colors.grey.shade700,
  shadow: Colors.black.withOpacity(0.3),
  scrim: Colors.black.withOpacity(0.7),
  inverseSurface: Colors.grey.shade100,
  onInverseSurface: Colors.black,
  inversePrimary: const Color(0xFF1E40AF),
  surfaceTint: const Color(0xFF1E40AF),
);

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Expense Tracker',
      // Light theme
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: kLightColorScheme,
        fontFamily: 'Inter',
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
          displayMedium: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.25,
          ),
          displaySmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          headlineLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
          headlineMedium: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          headlineSmall: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          titleLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          titleMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          titleSmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          bodyLarge: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            height: 1.5,
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            height: 1.5,
          ),
          bodySmall: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            height: 1.4,
          ),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: kLightColorScheme.primary,
          foregroundColor: kLightColorScheme.onPrimary,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
          iconTheme: IconThemeData(color: kLightColorScheme.onPrimary),
        ),
        cardTheme: CardThemeData(
          color: kLightColorScheme.surface,
          elevation: 4,
          shadowColor: kLightColorScheme.shadow.withOpacity(0.1),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ButtonStyle(
            backgroundBuilder: (context, states, child) => Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFFEAC5E),
                    Color(0xFFC779D0),
                    Color(0xFF4BC0C8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: child,
            ),
            foregroundColor: MaterialStateProperty.all(Colors.black),
            elevation: MaterialStateProperty.all(2),
            shadowColor: MaterialStateProperty.all(
              kLightColorScheme.shadow.withOpacity(0.2),
            ),
            padding: MaterialStateProperty.all(
              const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            shape: MaterialStateProperty.all(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            textStyle: MaterialStateProperty.all(
              const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: kLightColorScheme.primary,
          foregroundColor: kLightColorScheme.onPrimary,
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: kLightColorScheme.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: kLightColorScheme.outline),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: kLightColorScheme.outline.withOpacity(0.5),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: kLightColorScheme.primary, width: 2),
          ),
          labelStyle: TextStyle(
            color: kLightColorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w500,
          ),
          hintStyle: TextStyle(
            color: kLightColorScheme.onSurfaceVariant.withOpacity(0.7),
          ),
        ),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: kLightColorScheme.inverseSurface,
          contentTextStyle: TextStyle(
            color: kLightColorScheme.onInverseSurface,
            fontWeight: FontWeight.w500,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          behavior: SnackBarBehavior.floating,
        ),
      ),

      // Dark theme
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: kDarkColorScheme,
        fontFamily: 'Inter',
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
          displayMedium: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.25,
          ),
          displaySmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          headlineLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
          headlineMedium: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          headlineSmall: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          titleLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          titleMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          titleSmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          bodyLarge: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            height: 1.5,
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            height: 1.5,
          ),
          bodySmall: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            height: 1.4,
          ),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: kDarkColorScheme.surface,
          foregroundColor: kDarkColorScheme.onSurface,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
          iconTheme: IconThemeData(color: kDarkColorScheme.onSurface),
        ),
        cardTheme: CardThemeData(
          color: kDarkColorScheme.surface,
          elevation: 4,
          shadowColor: kDarkColorScheme.shadow.withOpacity(0.1),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ButtonStyle(
            backgroundBuilder: (context, states, child) => Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF360033), Color(0xFF0B8793)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: child,
            ),
            foregroundColor: MaterialStateProperty.all(
              kDarkColorScheme.onPrimary,
            ),
            elevation: MaterialStateProperty.all(2),
            shadowColor: MaterialStateProperty.all(
              kDarkColorScheme.shadow.withOpacity(0.2),
            ),
            padding: MaterialStateProperty.all(
              const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            shape: MaterialStateProperty.all(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            textStyle: MaterialStateProperty.all(
              const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: kDarkColorScheme.primary,
          foregroundColor: kDarkColorScheme.onPrimary,
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: kDarkColorScheme.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: kDarkColorScheme.outline),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: kDarkColorScheme.outline.withOpacity(0.5),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: kDarkColorScheme.primary, width: 2),
          ),
          labelStyle: TextStyle(
            color: kDarkColorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w500,
          ),
          hintStyle: TextStyle(
            color: kDarkColorScheme.onSurfaceVariant.withOpacity(0.7),
          ),
        ),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: kDarkColorScheme.inverseSurface,
          contentTextStyle: TextStyle(
            color: kDarkColorScheme.onInverseSurface,
            fontWeight: FontWeight.w500,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          behavior: SnackBarBehavior.floating,
        ),
      ),

      themeMode: ThemeMode.system,
      home: HomePage(),
    ),
  );
}
