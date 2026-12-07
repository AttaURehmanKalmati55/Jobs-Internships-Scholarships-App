import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryBlue = Color(0xFF0A66C2);
  static const Color accentGreen = Color(0xFF1DB954);
  static const Color lightBlue = Color(0xFFD6EEFF);
  static const Color softBg = Color(0xFFF3F8FD);
  static const Color darkNavy = Color(0xFF0D253F);
  static const Color textMuted = Color(0xFF5A6B7C);

  static const LinearGradient blueGreenGradient = LinearGradient(
    colors: [primaryBlue, accentGreen],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient screenBgGradient = LinearGradient(
    colors: [Color(0xFFEAF5FF), Color(0xFFF7FBFF), Color(0xFFE8F8F0)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      primaryColor: primaryBlue,
      scaffoldBackgroundColor: softBg,
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: darkNavy),
        titleTextStyle: TextStyle(
          color: darkNavy,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

