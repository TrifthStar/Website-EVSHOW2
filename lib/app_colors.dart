import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF27AE60);
  static const Color primaryLight = Color(0xFF2ECC71);
  static const Color primaryDark = Color(0xFF1E8449);
  static const Color accent = Color(0xFFF1C40F);
  static const Color background = Color(0xFF27AE60);
  static const Color white = Colors.white;
  static const Color cardBg = Colors.white;
  static const Color textDark = Color(0xFF1A472A);
  static const Color textGrey = Color(0xFF666666);
  static const Color greyLight = Color(0xFFEEEEEE);
  static const Color statusBerlangsung = Color(0xFF27AE60);
  static const Color statusBelum = Color(0xFFE67E22);
}

class AppGradient {
  static const LinearGradient greenGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF2ECC71), Color(0xFF27AE60)],
  );

  static const LinearGradient splashGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2ECC71), Color(0xFF1ABC9C)],
  );
}
