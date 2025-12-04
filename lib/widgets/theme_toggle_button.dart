import 'package:companion/providers/themes.dart';
import 'package:flutter/material.dart';

class ThemeToggleButton extends StatelessWidget {
  final ThemeProvider themeProvider;

  const ThemeToggleButton({Key? key, required this.themeProvider}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => themeProvider.toggleTheme(),
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: themeProvider.isDarkMode
                ? [const Color(0xFF6C63FF), const Color(0xFF5A52D5)]
                : [const Color(0xFFFFA726), const Color(0xFFFF7043)],
          ),
          boxShadow: [
            BoxShadow(
              color: themeProvider.isDarkMode
                  ? const Color(0xFF6C63FF).withOpacity(0.5)
                  : const Color(0xFFFFA726).withOpacity(0.5),
              blurRadius: 15,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Icon(
          themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
          color: Colors.white,
          size: 24,
        ),
      ),
    );
  }
}