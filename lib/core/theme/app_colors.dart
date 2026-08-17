import 'package:flutter/material.dart';

class AppColors {
  // Brand Palette
  static const Color primary = Color(0xFF0F6E5E); // Deep teal-green
  static const Color primaryLight = Color(0xFF4FA98C);
  static const Color secondary = Color(0xFF1D4E89); // Sky blue
  static const Color background = Color(0xFFF6FAF9);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF132A2A);
  static const Color textSecondary = Color(0xFF5C6B6B);
  static const Color error = Color(0xFFC0392B);

  // AQI Semantic Palette (WHO-style)
  static const Color aqiGood = Color(0xFF2ECC71); // 0-50
  static const Color aqiModerate = Color(0xFFF1C40F); // 51-100
  static const Color aqiSensitive = Color(0xFFE67E22); // 101-150
  static const Color aqiUnhealthy = Color(0xFFE74C3C); // 151-200
  static const Color aqiVeryUnhealthy = Color(0xFF8E44AD); // 201-300
  static const Color aqiHazardous = Color(0xFF7B241C); // 301+
}
