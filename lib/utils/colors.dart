import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF8B1538);
  static const Color secondary = Color(0xFFFFD700);
  static const Color background = Color(0xFF6B1129);
  static const Color cardBackground = Colors.white;
  static const Color textPrimary = Color(0xFF333333);
  static const Color player1 = Color(0xFFFFD700); // Yellow
  static const Color player2 = Color(0xFFFF4444); // Red
  
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF8B1538),
      Color(0xFF6B1129),
      Color(0xFF4A0E1F),
    ],
    stops: [0.0, 0.7, 1.0],
  );
}
