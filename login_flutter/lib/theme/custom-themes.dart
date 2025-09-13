import 'package:flutter/material.dart';

final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  useMaterial3: true,
  colorScheme: ColorScheme.light(
    primary: Colors.deepPurple.shade600,
    onPrimary: Colors.white,
    secondary: Colors.deepPurpleAccent.shade200,
    background: Colors.grey.shade100,
    surface: Colors.white,
    onSurface: Colors.black87,
  ),
  scaffoldBackgroundColor: Colors.grey.shade100,
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.deepPurple.shade600,
    foregroundColor: Colors.white,
    elevation: 2,
    iconTheme: const IconThemeData(color: Colors.white),
  ),
  cardColor: Colors.white,
  iconTheme: IconThemeData(color: Colors.deepPurpleAccent.shade200),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: Colors.white,
    selectedItemColor: Colors.deepPurple.shade600,
    unselectedItemColor: Colors.grey.shade600,
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Colors.black87),
    bodyMedium: TextStyle(color: Colors.black87),
    bodySmall: TextStyle(color: Colors.black54),
    titleLarge: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.deepPurple.shade600,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  ),
);

final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  useMaterial3: true,
  colorScheme: ColorScheme.dark(
    primary: Colors.deepPurple.shade300,
    onPrimary: Colors.black,
    secondary: Colors.deepPurpleAccent.shade100,
    background: const Color(0xFF1A1A1A),
    surface: const Color(0xFF2C2C2C),
    onSurface: Colors.white70,
  ),
  scaffoldBackgroundColor: const Color(0xFF1A1A1A),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF262626),
    foregroundColor: Colors.white,
    elevation: 2,
    iconTheme: IconThemeData(color: Colors.white),
  ),
  cardColor: const Color(0xFF2C2C2C),
  iconTheme: const IconThemeData(color: Colors.white70),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: const Color(0xFF262626),
    selectedItemColor: Colors.deepPurpleAccent,
    unselectedItemColor: Colors.grey.shade500,
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Colors.white),
    bodyMedium: TextStyle(color: Colors.white70),
    bodySmall: TextStyle(color: Colors.white60),
    titleLarge: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.deepPurple.shade300,
      foregroundColor: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  ),
);
