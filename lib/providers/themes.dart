import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = true;

  bool get isDarkMode => _isDarkMode;

  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  // Dark Theme
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xFF0A0E27),
      fontFamily: 'Poppins',
      primaryColor: const Color(0xFF6C63FF),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF6C63FF),
        elevation: 0,
      ),
    );
  }

  // Light Theme
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: const Color(0xFFF5F7FA),
      fontFamily: 'Poppins',
      primaryColor: const Color(0xFF6C63FF),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF6C63FF),
        elevation: 0,
      ),
    );
  }

  // Dark Mode Colors
  static const Color darkBackground = Color(0xFF0A0E27);
  static const Color darkSecondary = Color(0xFF1A1F3A);
  static const Color darkCard = Color(0xFF1E2442);
  static const Color darkInput = Color(0xFF151935);

  // Light Mode Colors
  static const Color lightBackground = Color(0xFFF5F7FA);
  static const Color lightSecondary = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightInput = Color(0xFFF0F2F5);
  static const Color lightText = Color(0xFF2C3E50);
  static const Color lightTextSecondary = Color(0xFF7F8C8D);

  // Get colors based on theme
  Color getBackgroundColor() => _isDarkMode ? darkBackground : lightBackground;
  Color getSecondaryColor() => _isDarkMode ? darkSecondary : lightSecondary;
  Color getCardColor() => _isDarkMode ? darkCard : lightCard;
  Color getInputColor() => _isDarkMode ? darkInput : lightInput;
  Color getTextColor() => _isDarkMode ? Colors.white : lightText;
  Color getSecondaryTextColor() => _isDarkMode ? Colors.white70 : lightTextSecondary;
}