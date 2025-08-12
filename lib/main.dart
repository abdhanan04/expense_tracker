import 'package:flutter/material.dart';
import 'package:expense_tracker/widgets/expenses.dart';


final kLightColorScheme = ColorScheme.fromSeed(
  seedColor: Color(0xFF769CDF), 
);

final kDarkColorScheme = ColorScheme.fromSeed(
  seedColor: Color(0xFF769CDF),
  brightness: Brightness.dark,
);

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      // Light theme
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: kLightColorScheme,
        appBarTheme: AppBarTheme(
          backgroundColor: kLightColorScheme.primaryContainer,
          foregroundColor: kLightColorScheme.onPrimaryContainer,
        ),
        cardTheme: CardThemeData(
          color: kLightColorScheme.secondaryContainer,
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kLightColorScheme.primaryContainer,
          ),
        ),
      ),

      // Dark theme
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: kDarkColorScheme,
        appBarTheme: AppBarTheme(
          backgroundColor: kDarkColorScheme.primaryContainer,
          foregroundColor: kDarkColorScheme.onPrimaryContainer,
        ),
        cardTheme: CardThemeData(
          color: kDarkColorScheme.secondaryContainer,
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kDarkColorScheme.primaryContainer,
          ),
        ),
      ),

      themeMode: ThemeMode.system, 
      home: Expenses(),
    ),
  );
}
